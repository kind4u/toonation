import Foundation

protocol ProductRepositoryProtocol {
    func fetchProducts() async throws -> ProductList
}
