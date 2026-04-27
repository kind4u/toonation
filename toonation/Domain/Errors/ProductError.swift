import Foundation

enum ProductError: Error {
    case networkUnavailable
    case serverError(message: String)
    case unknown

    var localizedDescription: String {
        switch self {
        case .networkUnavailable:
            return "네트워크에 연결할 수 없습니다."
        case .serverError(let message):
            return message
        case .unknown:
            return "알 수 없는 오류가 발생했습니다."
        }
    }
}
