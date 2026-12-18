import SwiftUI

// Dos pestañas: la API (P01) y Mi lista en Firestore (P04)
struct ContentView: View {
    @State private var watchlist = WatchlistViewModel()

    var body: some View {
        TabView {
            ShowsView()
                .tabItem { Label("Series", systemImage: "tv") }
            WatchlistView()
                .tabItem { Label("Mi lista", systemImage: "list.star") }
        }
        .environment(watchlist)
        // P04: el listener vive mientras la app está abierta
        .task { watchlist.startListening() }
        .onDisappear { watchlist.stopListening() }
        .alert("Error", isPresented: Binding(
            get: { watchlist.errorMessage != nil },
            set: { if !$0 { watchlist.errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(watchlist.errorMessage ?? "")
        }
    }
}
