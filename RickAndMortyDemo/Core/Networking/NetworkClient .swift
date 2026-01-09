import Foundation

actor NetworkClient {
    static let shared = NetworkClient()
    private init() {}

    private let session: URLSession = .shared

    func fetch<T: Decodable>(
        _ type: T.Type = T.self,
        from url: URL,
        decoder: JSONDecoder = JSONDecoder()
    ) async throws -> T {

        let (data, response) = try await session.data(from: url)

        guard let http = response as? HTTPURLResponse else {
            throw APIError.invalidResponse(statusCode: -1)
        }

        guard (200..<300).contains(http.statusCode) else {
            throw APIError.invalidResponse(statusCode: http.statusCode)
        }

        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw APIError.decodingError
        }
    }
}
