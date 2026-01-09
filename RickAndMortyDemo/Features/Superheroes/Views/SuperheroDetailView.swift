import SwiftUI

struct SuperheroDetailView: View {
    let heroID: String
    @Environment(\.openURL) private var openURL
    @StateObject private var viewModel: SuperheroesDetailViewModel

    init(heroID: String) {
        self.heroID = heroID
        _viewModel = StateObject(wrappedValue: SuperheroesDetailViewModel(heroID: heroID))
    }

    var body: some View {
        Group {
            if viewModel.isLoading && viewModel.hero == nil {
                ProgressView("Loading...")
            } else if let error = viewModel.errorMessage, viewModel.hero == nil {
                ContentUnavailableView("Error", systemImage: "exclamationmark.triangle", description: Text(error))
            } else if let hero = viewModel.hero {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        header(hero)

                        GroupBox("Biography") {
                            VStack(alignment: .leading, spacing: 8) {
                                infoRow("Publisher", hero.biography?.publisher)
                                infoRow("First appearance", hero.biography?.firstAppearance)
                                infoRow("Place of birth", hero.biography?.placeOfBirth)
                            }
                        }

                        GroupBox("Powerstats") {
                            VStack(alignment: .leading, spacing: 8) {
                                statRow("Intelligence", hero.powerstats?.intelligence)
                                statRow("Strength", hero.powerstats?.strength)
                                statRow("Speed", hero.powerstats?.speed)
                                statRow("Durability", hero.powerstats?.durability)
                                statRow("Power", hero.powerstats?.power)
                                statRow("Combat", hero.powerstats?.combat)
                            }
                        }
                    }
                    .padding()
                }
            } else {
                ContentUnavailableView("No data", systemImage: "person", description: Text("Hero not loaded"))
            }
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
        .task { await viewModel.loadIfNeeded() }
    }

    private func header(_ hero: SHHero) -> some View {
        HStack(spacing: 16) {
            // Placeholder: в приложении картинки блокируются
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(.secondarySystemBackground))
                Image(systemName: "photo")
                    .font(.system(size: 36))
                    .foregroundStyle(.secondary)
            }
            .frame(width: 120, height: 120)

            VStack(alignment: .leading, spacing: 8) {
                Text(hero.name)
                    .font(.title2).bold()

                Text(hero.biography?.fullName ?? "—")
                    .foregroundStyle(.secondary)

                if let url = hero.image?.url?.httpsFixedURL {
                    Button {
                        openURL(url)
                    } label: {
                        Label("Open image in Safari", systemImage: "safari")
                    }
                    .buttonStyle(.bordered)
                } else {
                    Text("No image URL")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()
        }
    }

    private func infoRow(_ title: String, _ value: String?) -> some View {
        HStack {
            Text(title).foregroundStyle(.secondary)
            Spacer()
            Text((value?.isEmpty == false) ? value! : "—")
        }
        .font(.subheadline)
    }

    private func statRow(_ title: String, _ value: String?) -> some View {
        HStack {
            Text(title).foregroundStyle(.secondary)
            Spacer()
            Text((value?.isEmpty == false) ? value! : "—")
                .monospacedDigit()
        }
        .font(.subheadline)
    }
}
#Preview {
    NavigationStack {
        SuperheroDetailView(heroID: "1")
    }
}
