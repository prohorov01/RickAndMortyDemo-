import SwiftUI

struct CharactersListView: View {
    @StateObject private var viewModel = CharactersViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.characters.isEmpty {
                    ProgressView("Loading…")
                } else if let error = viewModel.errorMessage, viewModel.characters.isEmpty {
                    VStack(spacing: 12) {
                        Text("Error").font(.headline)
                        Text(error)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.secondary)

                        Button("Retry") {
                            Task { await viewModel.initialLoadIfNeeded() }
                        }
                    }
                    .padding()
                } else {
                    List(viewModel.characters) { character in
                        NavigationLink {
                            CharacterDetailView(character: character)
                        } label: {
                            CharacterRowView(character: character)
                                .onAppear {
                                    viewModel.loadMoreIfNeeded(current: character)
                                }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Characters")
            .searchable(
                text: $viewModel.searchText,
                placement: .navigationBarDrawer,
                prompt: "Search by name"
            )
            .onSubmit(of: .search) {
                viewModel.reloadForSearch()
            }
            .onChange(of: viewModel.searchText) { oldValue, newValue in
                if newValue.isEmpty {
                    viewModel.clearSearch()
                }
            }
            .task {
                await viewModel.initialLoadIfNeeded()
            }
        }
    }
}

#Preview {
    CharactersListView()
}
