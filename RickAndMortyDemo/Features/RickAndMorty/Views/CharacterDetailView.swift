import SwiftUI

struct CharacterDetailView: View {
    let character: RMCharacter

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                AsyncImage(url: URL(string: character.image)) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                    case .success(let image):
                        image.resizable().scaledToFill()
                    case .failure:
                        Image(systemName: "person.crop.circle.badge.exclam")
                            .resizable().scaledToFit()
                    @unknown default:
                        EmptyView()
                    }
                }
                .frame(width: 200, height: 200)
                .clipShape(Circle())
                .shadow(radius: 8)
                .padding(.top, 24)

                Text(character.name)
                    .font(.largeTitle.bold())

                Text("\(character.species) • \(character.gender)")
                    .font(.title3)
                    .foregroundStyle(.secondary)

                Text("Status: \(character.status)")
                    .font(.headline)
                    .padding(.top, 8)

                if !character.type.isEmpty {
                    Text("Type: \(character.type)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer(minLength: 24)
            }
            .padding()
        }
        .navigationTitle(character.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
#Preview {
    NavigationStack {
        CharacterDetailView(
            character: .init(
                id: 1,
                name: "Rick Sanchez",
                status: "Alive",
                species: "Human",
                image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
                type: "",
                gender: "Male"
              
            )
        )
    }
}
