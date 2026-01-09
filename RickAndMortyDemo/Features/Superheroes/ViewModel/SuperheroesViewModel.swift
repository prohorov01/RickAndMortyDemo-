import Foundation
import Combine

@MainActor
final class SuperheroesViewModel: ObservableObject {
    @Published private(set) var heroes: [SHHero] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    @Published var searchText: String = ""

    private let api: SuperheroAPI

    init(api: SuperheroAPI = .shared) {
        self.api = api
    }

    func search() {
        Task { await load() }
    }

    func clearSearch() {
        searchText = ""
        heroes = []
        errorMessage = nil
    }

    private func load() async {
        isLoading = true
        errorMessage = nil
        do {
            heroes = try await api.searchHeroes(name: searchText)
        } catch {
            heroes = []
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
