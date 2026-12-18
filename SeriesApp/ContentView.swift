import SwiftUI

// Punto de partida: reemplaza esta vista por tu TabView (P01 y P04).
struct ContentView: View {
    var body: some View {
        ContentUnavailableView(
            "Series App",
            systemImage: "tv",
            description: Text("Empieza aquí: crea tus ViewModels y vistas siguiendo el enunciado.")
        )
    }
}

#Preview {
    ContentView()
}
