import SwiftUI

// P02: detalle · P03: guardar en Firestore
struct ShowDetailView: View {
    let show: Show
    @Environment(WatchlistViewModel.self) private var watchlist

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ShowPoster(url: show.imageURL)
                    .frame(height: 360)
                    .clipShape(.rect(cornerRadius: 16))

                Text(show.name)
                    .font(.largeTitle.bold())

                HStack {
                    Text(show.year)
                    if let rating = show.rating {
                        Label(String(format: "%.1f", rating), systemImage: "star.fill")
                            .foregroundStyle(.orange)
                    }
                }
                .foregroundStyle(.secondary)

                if !show.genres.isEmpty {
                    Text(show.genres.joined(separator: " · "))
                        .font(.subheadline)
                        .foregroundStyle(.tint)
                }

                Text(show.summary)

                Button {
                    watchlist.add(show)
                } label: {
                    Label(watchlist.contains(show) ? "En mi lista" : "Agregar a Mi lista",
                          systemImage: watchlist.contains(show) ? "checkmark" : "plus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .disabled(watchlist.contains(show))
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ShowDetailView(show: SampleShows.all[0])
    }
    .environment(WatchlistViewModel())
}
