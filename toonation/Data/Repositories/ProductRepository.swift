import Foundation

final class ProductRepository: ProductRepositoryProtocol {

    private let productAPI: ProductAPI

    init(productAPI: ProductAPI = .shared) {
        self.productAPI = productAPI
    }

    func fetchProducts() async throws -> ProductList {
        do {
            let dto = try await productAPI.fetchProducts()
            return dto.toDomain()
        } catch let error as APIError {
            throw handleError(error)
        } catch {
            throw ProductError.unknown
        }
    }

    private func handleError(_ error: APIError) -> ProductError {
        switch error {
        case .networkError:
            return .networkUnavailable
        case .serverError(let message):
            return .serverError(message: message)
        case .serverErrorWithData, .decodingError, .unknownError:
            return .serverError(message: error.localizedDescription)
        }
    }
}
