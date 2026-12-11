import Foundation
import SwiftData

/// Owns the ModelContext. Only this type touches SwiftData directly.
@MainActor
final class PasteStore {
    private let context: ModelContext
    private let mapper = PasteRecordMapper()

    init(container: ModelContainer) {
        self.context = ModelContext(container)
    }

    func fetchAll() throws -> [Paste] {
        let descriptor = FetchDescriptor<PasteRecord>(
            sortBy: [SortDescriptor(\.modifiedAt, order: .reverse)]
        )
        return try context.fetch(descriptor).map(mapper.paste(from:))
    }

    func fetch(id: UUID) throws -> Paste? {
        let descriptor = FetchDescriptor<PasteRecord>(
            predicate: #Predicate { $0.id == id }
        )
        return try context.fetch(descriptor).first.map(mapper.paste(from:))
    }

    func upsert(_ paste: Paste) throws {
        let id = paste.id
        let descriptor = FetchDescriptor<PasteRecord>(
            predicate: #Predicate { $0.id == id }
        )
        if let existing = try context.fetch(descriptor).first {
            try mapper.update(existing, from: paste)
        } else {
            context.insert(try mapper.record(from: paste))
        }
        try context.save()
    }

    func delete(id: UUID) throws {
        let descriptor = FetchDescriptor<PasteRecord>(
            predicate: #Predicate { $0.id == id }
        )
        for record in try context.fetch(descriptor) {
            context.delete(record)
        }
        try context.save()
    }
}
