import Foundation
import SwiftData

@Model
final class PasteRecord {
    @Attribute(.unique) var id: UUID
    var title: String
    var rtfdData: Data
    var plainText: String
    var createdAt: Date
    var modifiedAt: Date
    var isPinned: Bool
    var languageRaw: String?
    var deletedAt: Date?
    var imageData: Data?

    init(id: UUID,
         title: String,
         rtfdData: Data,
         plainText: String,
         createdAt: Date,
         modifiedAt: Date,
         isPinned: Bool,
         languageRaw: String?,
         deletedAt: Date? = nil,
         imageData: Data? = nil) {
        self.id = id
        self.title = title
        self.rtfdData = rtfdData
        self.plainText = plainText
        self.createdAt = createdAt
        self.modifiedAt = modifiedAt
        self.isPinned = isPinned
        self.languageRaw = languageRaw
        self.deletedAt = deletedAt
        self.imageData = imageData
    }
}
