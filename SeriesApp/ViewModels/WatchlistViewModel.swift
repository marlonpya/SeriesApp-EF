import Foundation
import Observation
import FirebaseFirestore

@MainActor
@Observable
final class WatchlistViewModel {
    var items: [WatchItem] = []
    var errorMessage: String?

    private let service = WatchlistService()
    private var listener: ListenerRegistration?

    // P03: ¿ya está guardada esta serie?
    func contains(_ show: Show) -> Bool {
        items.contains { $0.showId == show.id }
    }

    func add(_ show: Show) {
        guard !contains(show) else { return }
        do {
            try service.add(WatchItem(show: show))
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // P04: encender y apagar el listener
    func startListening() {
        guard listener == nil else { return }
        listener = service.listen { [weak self] items in
            Task { @MainActor in self?.items = items }
        } onError: { [weak self] error in
            Task { @MainActor in self?.errorMessage = error.localizedDescription }
        }
    }

    func stopListening() {
        listener?.remove()
        listener = nil
    }
}
