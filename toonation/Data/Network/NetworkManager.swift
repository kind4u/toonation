import Alamofire
import Foundation

final class NetworkManager {

    static let shared = NetworkManager()

    private(set) var session: Session

    private init() {
        let configuration = URLSessionConfiguration.default
        // MARK: 데이터 송수신 Timeout
        configuration.timeoutIntervalForRequest = 30
        configuration.timeoutIntervalForResource = 60

        self.session = Session(configuration: configuration)

        #if DEBUG
        print("NetworkManager initialized")
        #endif
    }

    // MARK: Request
    func request<T: Codable>(
        endpoint: String,
        method: HTTPMethod = .get,
        parameters: Parameters? = nil,
        encoding: ParameterEncoding = URLEncoding.default,
        responseType: T.Type
    ) async throws -> T {
        let url = APIConstants.baseURL + endpoint

        return try await withCheckedThrowingContinuation { continuation in
            session.request(
                url,
                method: method,
                parameters: parameters,
                encoding: encoding
            )
            .validate()
            .responseDecodable(of: responseType) { response in
                #if DEBUG
                if let statusCode = response.response?.statusCode {
                    print("Response Status: \(statusCode)")
                }
                #endif

                switch response.result {
                case .success(let value):
                    continuation.resume(returning: value)

                case .failure(let error):
                    #if DEBUG
                    print("Request failed: \(error)")
                    if let data = response.data, let raw = String(data: data, encoding: .utf8) {
                        print("Response body: \(raw)")
                    }
                    #endif

                    if let data = response.data {
                        continuation.resume(throwing: APIError.serverErrorWithData(data: data))
                    } else {
                        continuation.resume(throwing: APIError.networkError(error))
                    }
                }
            }
        }
    }
}
