import Foundation

// DTOs de la API de TVMaze (ya listos: no los modifiques).
// GET https://api.tvmaze.com/search/shows?q=star
// Respuesta: [ { "score": 0.9, "show": { "id": 1, "name": "...", ... } } ]

struct SearchResultDTO: Decodable {
    let score: Double
    let show: ShowDTO
}

struct ShowDTO: Decodable {
    let id: Int
    let name: String
    let genres: [String]
    let rating: RatingDTO
    let image: ImageDTO?          // puede venir null
    let summary: String?          // viene con HTML: <p>…</p>
    let premiered: String?

    struct RatingDTO: Decodable {
        let average: Double?
    }

    struct ImageDTO: Decodable {
        let medium: String
        let original: String
    }

    // DTO → modelo de la app
    func toShow() -> Show {
        Show(
            id: id,
            name: name,
            genres: genres,
            rating: rating.average,
            imageURL: image.flatMap { URL(string: $0.medium) },
            summary: (summary ?? "Sin descripción.").removingHTMLTags(),
            premiered: premiered
        )
    }
}

private extension String {
    // Quita las etiquetas HTML del resumen: "<p>Hola</p>" → "Hola"
    func removingHTMLTags() -> String {
        replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
