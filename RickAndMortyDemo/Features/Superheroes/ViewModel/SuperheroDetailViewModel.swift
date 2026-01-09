import Foundation
import Combine

@MainActor
final class SuperheroesDetailViewModel: ObservableObject {

    @Published private(set) var hero: SHHero?
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let api: SuperheroAPI
    private let heroID: String

    init(heroID: String, api: SuperheroAPI? = nil) {
        self.heroID = heroID
        self.api = api ?? .shared
    }

    func loadIfNeeded() async {
        guard hero == nil, !isLoading else { return }
        await load()
    }

    func reload() async {
        await load()
    }

    private func load() async {
        isLoading = true
        errorMessage = nil

        do {
            hero = try await api.fetchHero(id: heroID)
        } catch {
            hero = nil
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
