# Series App · Simulacro del examen final

**DAM II · Evaluación final (EF) · Simulacro** — rama **`base`** (punto de partida)

Una app de series de TV: busca series en la API de **TVMaze** (P01–P02) y guarda las que quieres ver en **Cloud Firestore**, en una pestaña «Mi lista» que se actualiza en tiempo real (P03–P04).

El examen final tiene **la misma estructura**, con la temática de tu aula. Este simulacro es público para que practiques y te guíes. La solución está en la rama [`solucion`](https://github.com/marlonpya/SeriesApp-EF/tree/solucion).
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
