import Foundation

// Errores de la API con mensajes en español para mostrar al usuario.
enum APIError: LocalizedError {
    case invalidURL
    case offline
    case badStatus(Int)
    case decoding

    var errorDescription: String? {
        switch self {
        case .invalidURL: "La dirección de la API no es válida."
        case .offline: "No hay conexión a internet."
        case .badStatus(429): "Demasiadas consultas seguidas. Espera unos segundos y vuelve a intentar."
        case .badStatus(let code): "El servidor respondió con el código \(code)."
        case .decoding: "No se pudo leer la respuesta del servidor."
        }
    }
}

// Servicio que consulta TVMaze (ya listo: no lo modifiques).
// Úsalo desde tu ViewModel:  let shows = try await service.searchShows(query: "star")
struct ShowAPIService {
    func searchShows(query: String) async throws -> [Show] {
        var components = URLComponents(string: "https://api.tvmaze.com/search/shows")
        components?.queryItems = [URLQueryItem(name: "q", value: query)]
        guard let url = components?.url else { throw APIError.invalidURL }

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(from: url)
        } catch {
            throw APIError.offline
        }

        if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
            throw APIError.badStatus(http.statusCode)
        }

        do {
            let results = try JSONDecoder().decode([SearchResultDTO].self, from: data)
            return results.map { $0.show.toShow() }
        } catch {
            throw APIError.decoding
        }
    }
}
