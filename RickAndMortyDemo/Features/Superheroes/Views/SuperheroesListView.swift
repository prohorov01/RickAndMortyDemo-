import SwiftUI

struct SuperheroesListView: View {
    @StateObject private var viewModel = SuperheroesViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.heroes.isEmpty {
                    ProgressView("Loading...")
                } else if let error = viewModel.errorMessage, viewModel.heroes.isEmpty {
                    ContentUnavailableView("Error", systemImage: "exclamationmark.triangle", description: Text(error))
                } else if viewModel.heroes.isEmpty {
                    ContentUnavailableView("No results", systemImage: "person.2", description: Text("Type a name to search"))
                } else {
                    List(viewModel.heroes) { hero in
                        NavigationLink(value: hero) {
                            SuperheroRowView(hero: hero)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Superheroes")
            .searchable(text: $viewModel.searchText, prompt: "Search hero name")
            .onSubmit(of: .search) { viewModel.search() }
            .toolbar {
                if !viewModel.searchText.isEmpty {
                    Button("Clear") { viewModel.clearSearch() }
                }
            }
            .navigationDestination(for: SHHero.self) { hero in
                SuperheroDetailView(heroID: hero.id)
            }
        }
    }
}

#Preview {
    SuperheroesListView()
}
