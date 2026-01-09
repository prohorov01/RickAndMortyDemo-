import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            CharactersListView()
                .tabItem { Label("Rick & Morty", systemImage: "person.3") }

            SuperheroesListView()
                .tabItem { Label("Superheroes", systemImage: "bolt.fill") }
        }
    }
}
