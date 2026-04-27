import Alamofire
import Foundation

final class ProductAPI {

    static let shared = ProductAPI()

    private let networkManager = NetworkManager.shared

    private init() {}

    // MARK: Endpoints (확장성)
    private enum Endpoint {
        static let products = "products"
    }

    // MARK: API Methods
    func fetchProducts() async throws -> ProductListDTO {
        return try await networkManager.request(
            endpoint: Endpoint.products,
            method: .get,
            responseType: ProductListDTO.self
        )
    }
}
