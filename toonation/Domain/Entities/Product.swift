import Foundation

struct Product {
    let id: Int
    let title: String
    let price: Double
    let thumbnail: String
}

struct ProductList {
    let products: [Product]
    let total: Int
}
