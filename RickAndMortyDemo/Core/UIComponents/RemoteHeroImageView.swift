import SwiftUI

struct RemoteHeroImageView: View {
    let heroID: String
    let size: CGFloat
    let cornerRadius: CGFloat

    @State private var imageURL: URL?
    @State private var isLoading = false

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(Color(.secondarySystemBackground))

            Image(systemName: "photo")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.secondary)
                .padding(18)
        }
        .frame(width: size, height: size)
    }
}
