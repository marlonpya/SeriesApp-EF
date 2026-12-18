import Foundation
import FirebaseFirestore

// P03 y P04: lectura y escritura en Firestore
struct WatchlistService {
    private var collection: CollectionReference {
        Firestore.firestore().collection("watchlist")
    }

    // P03: guardar
    func add(_ item: WatchItem) throws {
        _ = try collection.addDocument(from: item)
    }

    // P04: escuchar en tiempo real (los más recientes primero)
    func listen(onChange: @escaping ([WatchItem]) -> Void,
                onError: @escaping (Error) -> Void) -> ListenerRegistration {
        collection
            .order(by: "addedAt", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error {
                    onError(error)
                    return
                }
                let items = snapshot?.documents.compactMap { document in
                    try? document.data(as: WatchItem.self)
                } ?? []
                onChange(items)
            }
    }
}
