import Foundation

struct RickAndMortyAPI {
    static let shared = RickAndMortyAPI()

    private let baseURL = URL(string: "https://rickandmortyapi.com/api")!
    private let client: NetworkClient

    init(client: NetworkClient = .shared) {
        self.client = client
    }

    func fetchCharacters(page: Int = 1, name: String? = nil) async throws -> RMCharactersResponse {
        var components = URLComponents(
            url: baseURL.appendingPathComponent("character"),
            resolvingAgainstBaseURL: false
        )

        var queryItems: [URLQueryItem] = [
            .init(name: "page", value: String(page))
        ]

        if let name, !name.isEmpty {
            queryItems.append(.init(name: "name", value: name))
        }

        components?.queryItems = queryItems

        guard let url = components?.url else {
            throw APIError.invalidURL
        }

        return try await client.fetch(RMCharactersResponse.self, from: url)
    }

    func fetchCharacters(from url: URL) async throws -> RMCharactersResponse {
        try await client.fetch(RMCharactersResponse.self, from: url)
    }
}
