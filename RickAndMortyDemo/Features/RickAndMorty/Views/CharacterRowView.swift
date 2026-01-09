import SwiftUI

struct CharacterRowView: View {
    let character: RMCharacter

    var body: some View {
        HStack(spacing: 12) {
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
            .frame(width: 60, height: 60)
            .clipShape(Circle())

            VStack(alignment: .leading, spacing: 4) {
                Text(character.name).font(.headline)
                Text("\(character.species) • \(character.status)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    CharacterRowView(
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
