import Foundation

// Datos de ejemplo para los #Preview (sin internet, sin imágenes).
enum SampleShows {
    static let all: [Show] = [
        Show(id: 169, name: "Breaking Bad", genres: ["Drama", "Crime", "Thriller"], rating: 9.2,
             imageURL: nil,
             summary: "Un profesor de química con cáncer terminal se asocia con un exalumno para fabricar y vender metanfetamina.",
             premiered: "2008-01-20"),
        Show(id: 526, name: "The Office", genres: ["Comedy"], rating: 8.6,
             imageURL: nil,
             summary: "La vida diaria de los empleados de una oficina de venta de papel, contada como un documental.",
             premiered: "2005-03-24"),
        Show(id: 2993, name: "Stranger Things", genres: ["Drama", "Fantasy", "Science-Fiction"], rating: 8.6,
             imageURL: nil,
             summary: "Un grupo de amigos busca a un niño desaparecido y descubre experimentos secretos y una niña con poderes.",
             premiered: "2016-07-15")
    ]
}
