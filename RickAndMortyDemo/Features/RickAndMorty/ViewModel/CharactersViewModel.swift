import Foundation
import Combine

@MainActor
final class CharactersViewModel: ObservableObject {
    @Published private(set) var characters: [RMCharacter] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    @Published var searchText: String = ""

    private let api: RickAndMortyAPI
    private var nextPageURL: URL?

    init(api: RickAndMortyAPI = .shared) {
        self.api = api
    }

    func initialLoadIfNeeded() async {
        guard characters.isEmpty, !isLoading else { return }
        await loadCharacters(reset: true)
    }

    func reloadForSearch() {
        Task { await loadCharacters(reset: true) }
    }

    func clearSearch() {
        searchText = ""
        Task { await loadCharacters(reset: true) }
    }

    func loadMoreIfNeeded(current character: RMCharacter) {
        guard !isLoading,
              let last = characters.last,
              last.id == character.id,
              nextPageURL != nil else { return }

        Task { await loadCharacters(reset: false) }
    }

    private func loadCharacters(reset: Bool) async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let response: RMCharactersResponse

            if reset {
                let nameQuery = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
                response = try await api.fetchCharacters(
                    page: 1,
                    name: nameQuery.isEmpty ? nil : nameQuery
                )
            } else {
                guard let next = nextPageURL else { return }
                response = try await api.fetchCharacters(from: next)
            }

            if reset {
                characters = response.results
            } else {
                characters += response.results
            }

            if let next = response.info.next, let url = URL(string: next) {
                nextPageURL = url
            } else {
                nextPageURL = nil
            }

        } catch {
            if reset { characters = [] }
            errorMessage = mapError(error)
        }
    }

    private func mapError(_ error: Error) -> String {
        if let apiError = error as? APIError {
            switch apiError {
            case .invalidURL:
                return "Invalid URL."
            case .invalidResponse(let statusCode):
                return "Server error (status \(statusCode))."
            case .decodingError:
                return "Failed to decode data."
            }
        }
        if let urlError = error as? URLError {
            return urlError.localizedDescription
        }
        return error.localizedDescription
    }
}
