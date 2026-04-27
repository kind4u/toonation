import Foundation

enum APIError: Error {
    case serverError(message: String)
    case serverErrorWithData(data: Data)
    case networkError(Error)
    case decodingError
    case unknownError

    var localizedDescription: String {
        switch self {
        case .serverError(let message):
            return message
        case .serverErrorWithData(let data):
            return parseErrorMessage(from: data) ?? "서버 오류가 발생했습니다."
        case .networkError(let error):
            return "네트워크 에러가 발생했습니다."
        case .decodingError:
            return "데이터 파싱에 실패했습니다."
        case .unknownError:
            return "알 수 없는 오류가 발생했습니다."
        }
    }

    private func parseErrorMessage(from data: Data) -> String? {
        guard let errorResponse = try? JSONDecoder().decode(APIErrorResponse.self, from: data),
              let message = errorResponse.message, !message.isEmpty else {
            return String(data: data, encoding: .utf8)
        }
        return message
    }
}

struct APIErrorResponse: nonisolated Decodable {
    let message: String?
}
