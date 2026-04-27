import Foundation

struct APIConstants {
    static let baseURL = "https://dummyjson.com/"

    struct HeaderKeys {
        static let contentType = "Content-Type"
        static let authorization = "Authorization"
    }

    struct ContentType {
        static let json = "application/json"
    }
}
