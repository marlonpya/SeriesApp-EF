# Sustentación · preguntas orales y respuestas

Practica respondiendo con tus palabras y señalando en el código dónde ocurre cada cosa.

## P01 · API y estados

**¿Qué estados tiene `ShowsViewModel` y para qué sirven?**
`LoadState` tiene tres casos: `.loading` (muestra `ProgressView`), `.failed(String)` (muestra el mensaje y «Reintentar») y `.loaded([Show])` (muestra el grid). La vista hace un `switch` sobre el estado: solo dibuja.

**¿Por qué la app no se congela mientras carga?**
`searchShows(query:)` es `async`: con `await` la función espera la respuesta sin bloquear el hilo principal. La llamamos desde `.task`, que se ejecuta al aparecer la vista y se cancela al salir.

**¿Para qué sirven el DTO y `Codable`?**
`ShowDTO` tiene la forma exacta del JSON de TVMaze y es `Decodable`: `JSONDecoder` lo llena solo. `toShow()` lo convierte en `Show`, el modelo limpio que usa la app (por ejemplo, quita el HTML del resumen).

## P02 · Detalle

**¿Cómo llega la serie al detalle?**
`NavigationLink(value: show)` envía la serie como valor y `.navigationDestination(for: Show.self)` decide qué vista abrir. Por eso `Show` es `Hashable`.

## P03 · Guardar en Firestore

**¿Qué hace `@DocumentID`?**
Al leer, Firestore pone en `id` el identificador del documento. Al guardar un `WatchItem` nuevo, `id` es `nil` y Firestore genera uno.

**¿Qué hace `addDocument(from:)`?**
Convierte el `WatchItem` en documento usando `Codable` y lo agrega a la colección `watchlist` con un id nuevo.

**¿Cómo evitas guardar dos veces la misma serie?**
`contains(_:)` busca el `showId` en la lista que ya llegó por el listener; si está, el botón se deshabilita y `add(_:)` no guarda.

## P04 · Mi lista en tiempo real

**¿Cómo funciona `addSnapshotListener`?**
Se registra una vez y Firestore llama al closure cada vez que la colección cambia, con todos los documentos ordenados por `addedAt`. Así la lista se actualiza sin recargar.

**¿Por qué hay que llamar a `remove()`?**
El listener sigue recibiendo cambios (y gastando datos) aunque ya no se vea la pantalla. `remove()` lo apaga.

**¿Por qué usamos `Task { @MainActor in ... }` dentro del listener?**
El closure puede ejecutarse fuera del hilo principal; la interfaz solo se cambia en el hilo principal.

## P05 · Reglas

**¿Qué permiten tus reglas?**
Cualquiera puede leer `watchlist`; solo se crean documentos con `showId`, `name`, `imageURL` y `addedAt` con sus tipos correctos; nadie puede editar ni borrar desde la app. Las reglas se validan en el servidor, aunque alguien modifique la app.
