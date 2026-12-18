import Foundation

// Modelo que usa la app (ya listo: no lo modifiques).
struct Show: Identifiable, Hashable {
    let id: Int
    let name: String
    let genres: [String]
    let rating: Double?
    let imageURL: URL?
    let summary: String
    let premiered: String?

    // Año de estreno, por ejemplo "2008"
    var year: String {
        premiered.map { String($0.prefix(4)) } ?? "—"
    }
}
