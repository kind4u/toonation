import Foundation

protocol FetchProductsUseCaseProtocol {
    func execute() async throws -> ProductList
}

final class FetchProductsUseCase: FetchProductsUseCaseProtocol {

    private let repository: ProductRepositoryProtocol

    init(repository: ProductRepositoryProtocol) {
        self.repository = repository
    }

    func execute() async throws -> ProductList {
        try await repository.fetchProducts()
    }
}
