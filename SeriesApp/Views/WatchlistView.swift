import SwiftUI

// P04: Mi lista en tiempo real
struct WatchlistView: View {
    @Environment(WatchlistViewModel.self) private var watchlist

    var body: some View {
        NavigationStack {
            List(watchlist.items) { item in
                HStack(spacing: 12) {
                    ShowPoster(url: item.imageURL.flatMap(URL.init(string:)))
                        .frame(width: 50, height: 70)
                        .clipShape(.rect(cornerRadius: 6))
                    VStack(alignment: .leading) {
                        Text(item.name).font(.headline)
                        Text(item.addedAt, format: .dateTime.day().month().hour().minute())
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .overlay {
                if watchlist.items.isEmpty {
                    ContentUnavailableView("Tu lista está vacía", systemImage: "list.star",
                                           description: Text("Agrega series desde su detalle."))
                }
            }
            .navigationTitle("Mi lista")
        }
    }
}

#Preview {
    WatchlistView()
        .environment(WatchlistViewModel())
}
