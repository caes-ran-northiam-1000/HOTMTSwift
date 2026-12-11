import Foundation
import Observation

@Observable
@MainActor
final class AppEnvironment {
    let persistence: PersistenceController
    let repository: PasteRepository
    let clipboard: ClipboardService
    let share: ShareService
    let export: ExportService
    let search: SearchService
    let pinning: PinningService

    init(persistence: PersistenceController = PersistenceController(),
         inMemory: Bool = false) {
        let controller = inMemory ? PersistenceController(inMemory: true) : persistence
        self.persistence = controller
        self.repository = PasteRepository(store: PasteStore(container: controller.container))
        self.clipboard = ClipboardService()
        self.share = ShareService()
        self.export = ExportService()
        self.search = SearchService()
        self.pinning = PinningService(repository: repository)
    }
}
