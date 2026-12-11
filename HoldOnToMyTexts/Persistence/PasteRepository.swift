import Foundation

/// The only persistence interface view models use.
@MainActor
final class PasteRepository {
    private let store: PasteStore

    init(store: PasteStore) {
        self.store = store
    }

    /// Creates a repository backed by an in-memory store, optionally pre-populated. Used by tests and previews.
    static func inMemory(seed: [Paste] = []) throws -> PasteRepository {
        let container = PersistenceController(inMemory: true).container
        let store = PasteStore(container: container)
        let repository = PasteRepository(store: store)
        for paste in seed {
            try store.upsert(paste)
        }
        return repository
    }

    func fetchAll() async throws -> [Paste] {
        try store.fetchAll().filter { $0.metadata.deletedAt == nil }
    }

    func fetch(id: UUID) async throws -> Paste {
        guard let paste = try store.fetch(id: id) else {
            throw RepositoryError.notFound(id)
        }
        return paste
    }

    func save(_ paste: Paste) async throws {
        try store.upsert(paste)
    }

    func delete(id: UUID) async throws {
        try store.delete(id: id)
    }

    // Bin operations
    func fetchBin() async throws -> [Paste] {
        try store.fetchAll().filter { $0.metadata.deletedAt != nil }
    }

    func moveToBin(id: UUID) async throws {
        guard var paste = try store.fetch(id: id) else {
            throw RepositoryError.notFound(id)
        }
        paste.metadata.deletedAt = .now
        try store.upsert(paste)
    }

    func restoreFromBin(id: UUID) async throws {
        guard var paste = try store.fetch(id: id) else {
            throw RepositoryError.notFound(id)
        }
        paste.metadata.deletedAt = nil
        try store.upsert(paste)
    }

    func permanentlyDelete(id: UUID) async throws {
        try store.delete(id: id)
    }
}

enum RepositoryError: Error, LocalizedError {
    case notFound(UUID)

    var errorDescription: String? {
        switch self {
        case .notFound(let id): "No paste found with id \(id.uuidString)."
        }
    }
}
