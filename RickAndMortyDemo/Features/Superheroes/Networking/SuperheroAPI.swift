//import Foundation
//
//struct SuperheroAPI {
//    static let shared = SuperheroAPI()
//
//    private let client: NetworkClient
//    private let baseURL = URL(string: "https://superheroapi.com/api.php")!
//    private let token: String
//
//    init(client: NetworkClient = .shared, token: String? = nil) {
//        self.client = client
//        self.token = token
//            ?? (Bundle.main.object(forInfoDictionaryKey: "SUPERHERO_API_TOKEN") as? String ?? "")
//    }
//
//    func searchHeroes(name: String) async throws -> [SHHero] {
//        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
//        guard !trimmed.isEmpty else { return [] }
//        guard !token.isEmpty else { throw SHEndpointError.missingToken }
//
//        let encoded = trimmed.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? trimmed
//
//        let url = baseURL
//            .appendingPathComponent(token)
//            .appendingPathComponent("search")
//            .appendingPathComponent(encoded)
//
//        let response = try await client.fetch(SHSearchResponse.self, from: url)
//
//        if response.response.lowercased() == "success" {
//            return response.results ?? []
//        } else {
//            throw SHEndpointError.apiError(message: response.error ?? "Unknown API error")
//        }
//    }
//
//    func fetchHero(id: String) async throws -> SHHero {
//        guard !token.isEmpty else { throw SHEndpointError.missingToken }
//
//        let url = baseURL
//            .appendingPathComponent(token)
//            .appendingPathComponent(id)
//
//        return try await client.fetch(SHHero.self, from: url)
//    }
//}
import Foundation

struct SuperheroAPI {
    static let shared = SuperheroAPI()

    private let client: NetworkClient
    private let baseURL = URL(string: "https://superheroapi.com/api.php")!
    private let token: String

    init(client: NetworkClient = .shared, token: String? = nil) {
        self.client = client
        let raw = token ?? AppConfig.superheroToken
        self.token = raw.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    func searchHeroes(name: String) async throws -> [SHHero] {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return [] }
        guard !token.isEmpty else { throw SHEndpointError.missingToken }

        let encoded = trimmed.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? trimmed

        let url = baseURL
            .appendingPathComponent(token)
            .appendingPathComponent("search")
            .appendingPathComponent(encoded)

        let response = try await client.fetch(SHSearchResponse.self, from: url)

        if response.response.lowercased() == "success" {
            return response.results ?? []
        } else {
            throw SHEndpointError.apiError(message: response.error ?? "Unknown API error")
        }
    }

    func fetchHero(id: String) async throws -> SHHero {
        guard !token.isEmpty else { throw SHEndpointError.missingToken }

        let url = baseURL
            .appendingPathComponent(token)
            .appendingPathComponent(id)

        return try await client.fetch(SHHero.self, from: url)
    }
}
