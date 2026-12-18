import Foundation
import FirebaseFirestore

// P03: documento de la colección "watchlist" en Firestore
struct WatchItem: Identifiable, Codable {
    @DocumentID var id: String?
    let showId: Int
    let name: String
    let imageURL: String?
    let addedAt: Date

    init(show: Show, addedAt: Date = .now) {
        self.showId = show.id
        self.name = show.name
        self.imageURL = show.imageURL?.absoluteString
        self.addedAt = addedAt
    }
}
