import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse(statusCode: Int)
    case decodingError

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL."
        case .invalidResponse(let statusCode):
            return "Server error (status \(statusCode))."
        case .decodingError:
            return "Failed to decode server response."
        }
    }
}
