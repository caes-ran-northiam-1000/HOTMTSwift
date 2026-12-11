import Foundation

struct PasteMetadata: Hashable {
    var createdAt: Date
    var modifiedAt: Date
    var isPinned: Bool
    var language: SyntaxLanguage?
    var deletedAt: Date? // nil if not deleted, set to deletion date if in bin
}
