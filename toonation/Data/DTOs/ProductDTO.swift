import Foundation

struct ProductDTO: Codable {
    let id: Int
    let title: String
    let price: Double
    let thumbnail: String

    func toDomain() -> Product {
        Product(
            id: id,
            title: title,
            price: price,
            thumbnail: thumbnail
        )
    }
}

struct ProductListDTO: Codable {
    let products: [ProductDTO]
    let total: Int

    func toDomain() -> ProductList {
        ProductList(
            products: products.map { $0.toDomain() },
            total: total
        )
    }
}
