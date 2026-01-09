import SwiftUI

struct SuperheroRowView: View {
    let hero: SHHero

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.secondarySystemBackground))
                Image(systemName: "person.crop.square")
                    .font(.system(size: 28))
                    .foregroundStyle(.secondary)
            }
            .frame(width: 60, height: 60)

            VStack(alignment: .leading, spacing: 4) {
                Text(hero.name)
                    .font(.headline)

                Text(hero.biography?.publisher ?? "—")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }
}
#Preview {
    SuperheroRowView(
        hero: SHHero(
            id: "1",
            name: "Batman",
            powerstats: nil,
            biography: .init(fullName: "Bruce Wayne", placeOfBirth: nil, firstAppearance: nil, publisher: "DC Comics"),
            image: .init(url: "https://www.superherodb.com/pictures2/portraits/10/100/639.jpg")
        )
    )
}
