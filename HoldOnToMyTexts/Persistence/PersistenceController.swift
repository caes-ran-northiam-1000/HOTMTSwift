import Foundation
import SwiftData

final class PersistenceController {
    let container: ModelContainer

    init(inMemory: Bool = false) {
        let configuration = ModelConfiguration(
            "HoldOnToMyTexts",
            isStoredInMemoryOnly: inMemory
        )
        do {
            container = try ModelContainer(
                for: PasteRecord.self,
                migrationPlan: PasteMigrationPlan.self,
                configurations: configuration
            )
        } catch {
            fatalError("Failed to create model container: \(error)")
        }
    }
}
