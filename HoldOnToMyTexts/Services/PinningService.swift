import Foundation

/// Toggles the pinned state of a paste through the repository.
@MainActor
struct PinningService {
    let repository: PasteRepository

    func togglePin(_ id: UUID) async {
        guard var paste = try? await repository.fetch(id: id) else { return }
        paste.metadata.isPinned.toggle()
        paste.metadata.modifiedAt = .now
        try? await repository.save(paste)
        NotificationCenter.default.post(name: .pasteDeleted, object: nil) // Trigger list refresh
    }
}
