import Foundation
import Observation

@Observable
@MainActor
final class PasteCardViewModel {
    let paste: Paste
    var isShowingRename = false
    var isShowingDeleteConfirm = false

    private let repository: PasteRepository
    private let clipboard: ClipboardService
    private let pinning: PinningService
    private let share: ShareService

    init(paste: Paste,
         repository: PasteRepository,
         clipboard: ClipboardService,
         pinning: PinningService,
         share: ShareService) {
        self.paste = paste
        self.repository = repository
        self.clipboard = clipboard
        self.pinning = pinning
        self.share = share
    }

    var previewText: String {
        String(paste.content.plainText.prefix(120))
    }

    func perform(_ action: PasteAction) async {
        switch action {
        case .copy:
            clipboard.copy(paste.content.attributedText)
        case .share:
            share.present(for: paste)
        case .pin:
            await pinning.togglePin(paste.id)
        case .rename:
            isShowingRename = true
        case .delete:
            isShowingDeleteConfirm = true
        }
    }

    func confirmDelete() async {
        try? await repository.moveToBin(id: paste.id)
    }

    func rename(to title: String) async {
        var updatedPaste = paste
        updatedPaste.title = title
        updatedPaste.metadata.modifiedAt = .now
        try? await repository.save(updatedPaste)
    }
}
