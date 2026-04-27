import Foundation
import Observation

@Observable
final class ProductListViewModel {

    private(set) var products: [Product] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let fetchProductsUseCase: FetchProductsUseCaseProtocol

    init(fetchProductsUseCase: FetchProductsUseCaseProtocol) {
        self.fetchProductsUseCase = fetchProductsUseCase
    }

    @MainActor
    func fetchProducts() async {
        isLoading = true
        errorMessage = nil
        do {
            let result = try await fetchProductsUseCase.execute()
            products = result.products.sorted { $0.price > $1.price }
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
