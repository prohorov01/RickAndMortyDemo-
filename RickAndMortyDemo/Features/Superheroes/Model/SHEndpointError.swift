import Foundation

enum SHEndpointError: LocalizedError {
    case missingToken
    case apiError(message: String)

    var errorDescription: String? {
        switch self {
        case .missingToken:
            return "Superhero API token is missing."
        case .apiError(let message):
            return message
        }
    }
}
