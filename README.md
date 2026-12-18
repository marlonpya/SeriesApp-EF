# Series App · Simulacro del examen final

**DAM II · Evaluación final (EF) · Simulacro** — rama **`solucion`**

Solución completa del simulacro. El punto de partida está en la rama [`base`](https://github.com/marlonpya/SeriesApp-EF/tree/base) (rama por defecto).

## Cómo está resuelto

```
SeriesApp/
├─ ContentView.swift              TabView: Series y Mi lista (inyecta WatchlistViewModel)
├─ ViewModels/ShowsViewModel      P01: LoadState + loadShows() async
├─ ViewModels/WatchlistViewModel  P03 add · P04 startListening / stopListening
├─ Models/WatchItem               P03: Codable + @DocumentID
├─ Services/WatchlistService      P03 addDocument(from:) · P04 addSnapshotListener
├─ Views/ShowsView                P01: estados + LazyVGrid + .searchable · P02 NavigationLink
├─ Views/ShowDetailView           P02 detalle · P03 botón «Agregar a Mi lista»
├─ Views/WatchlistView            P04: lista en tiempo real
└─ firestore.rules                P05: reglas de la colección watchlist
```

Recuerda: agrega **tu** `GoogleService-Info.plist` antes de ejecutar.
## Preparación antes del examen (obligatoria)

En el aula se corta el internet. Haz esto en casa **con tu grupo**:

1. **Crea el proyecto de Firebase del grupo** siguiendo el *Manual: crear tu proyecto de Firebase* (Blackboard). Usa el bundle ID `pe.edu.cibertec.SeriesApp`.
2. Crea la base de datos **Cloud Firestore** en modo de producción.
3. Descarga tu `GoogleService-Info.plist` y **arrástralo a la carpeta `SeriesApp`** en Xcode (target SeriesApp marcado).
4. Abre `SeriesApp.xcodeproj` (Xcode 16 o superior) y espera a que descargue **firebase-ios-sdk 11.15.0**.
5. Compila con **⌘B** y ejecuta con **⌘R**. Si la app abre sin cerrarse, tu Firebase está bien conectado.

> Sin tu `GoogleService-Info.plist` la app se cierra al abrir: es lo esperado.

## Qué te damos listo (no lo modifiques)

| Archivo | Qué hace |
|---|---|
| `SeriesAppApp.swift` | `FirebaseApp.configure()` |
| `Models/Show.swift` | Modelo de la app |
| `Models/ShowDTO.swift` | DTOs `Decodable` de TVMaze y `toShow()` |
| `Services/ShowAPIService.swift` | `searchShows(query:) async throws -> [Show]` y `APIError` |
| `Data/SampleShows.swift` | 3 series de ejemplo para los `#Preview` |

API: [TVMaze](https://www.tvmaze.com/api), gratis y sin clave. Ejemplo: `https://api.tvmaze.com/search/shows?q=star`. Tiene un límite de unas 20 consultas cada 10 segundos por red: si todo el salón consulta a la vez puede responder **429**; el servicio ya lo convierte en un mensaje claro.

## Rúbrica (20 puntos)

| # | Pregunta | Puntos |
|---|---|---|
| P01 | Pantalla principal: ViewModel `@Observable` con estados (cargando, error, datos) que usa el servicio; lista o grid con `AsyncImage` | 5 |
| P02 | Detalle de la serie con `NavigationStack` y `NavigationLink` | 3 |
| P03 | Guardar en Firestore: modelo `Codable` con `@DocumentID` y `addDocument(from:)` desde el detalle | 4 |
| P04 | Pantalla «Mi lista» en tiempo real con `addSnapshotListener` y `remove()` | 4 |
| P05 | Reglas de seguridad publicadas (`firestore.rules`), repositorio con README e integrantes, código en inglés y MVVM | 2 |
| Oral | Una pregunta individual sobre el código del grupo | 2 |

## Entregables

1. **Repositorio en GitHub** (público) con el código y un README que tenga los integrantes (código y nombre).
2. **Zip del proyecto** subido a Blackboard.
