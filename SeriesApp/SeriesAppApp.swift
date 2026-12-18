import SwiftUI
import FirebaseCore

@main
struct SeriesAppApp: App {
    init() {
        // Conecta con TU proyecto de Firebase (lee GoogleService-Info.plist).
        // Si la app se cierra al abrir, revisa que agregaste tu plist a la carpeta SeriesApp.
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
