import SwiftUI

// P01: pantalla principal con la API y sus estados
struct ShowsView: View {
    @State private var viewModel = ShowsViewModel()
    private let columns = [GridItem(.adaptive(minimum: 150), spacing: 16)]

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Series")
                .navigationDestination(for: Show.self) { show in
                    ShowDetailView(show: show)
                }
                .searchable(text: $viewModel.query, prompt: "Buscar series")
                .onSubmit(of: .search) {
                    Task { await viewModel.loadShows() }
                }
                .task { await viewModel.loadShows() }
                .refreshable { await viewModel.loadShows() }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Cargando series…")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .failed(let message):
            ContentUnavailableView {
                Label("No se pudo cargar", systemImage: "wifi.exclamationmark")
            } description: {
                Text(message)
            } actions: {
                Button("Reintentar") {
                    Task { await viewModel.loadShows() }
                }
                .buttonStyle(.borderedProminent)
            }
        case .loaded(let shows) where shows.isEmpty:
            ContentUnavailableView.search(text: viewModel.query)
        case .loaded(let shows):
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(shows) { show in
                        // P02: navegación al detalle
                        NavigationLink(value: show) {
                            ShowCard(show: show)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    ShowsView()
        .environment(WatchlistViewModel())
}
