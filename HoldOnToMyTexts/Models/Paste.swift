import Foundation

struct Paste: Identifiable, Hashable {
    let id: UUID
    var title: String
    var content: PasteContent
    var metadata: PasteMetadata
}
