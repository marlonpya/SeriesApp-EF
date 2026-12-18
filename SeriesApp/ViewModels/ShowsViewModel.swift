import Foundation
import Observation

// P01: estados de la pantalla principal
enum LoadState {
    case loading
    case loaded([Show])
    case failed(String)
}

@MainActor
@Observable
final class ShowsViewModel {
    var state: LoadState = .loading
    var query = "star"

    private let service = ShowAPIService()

    func loadShows() async {
        state = .loading
        let text = query.trimmingCharacters(in: .whitespaces)
        do {
            let shows = try await service.searchShows(query: text.isEmpty ? "star" : text)
            state = .loaded(shows)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
