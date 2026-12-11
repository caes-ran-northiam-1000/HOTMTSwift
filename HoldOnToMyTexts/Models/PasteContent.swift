import Foundation

struct PasteContent: Hashable {
    /// Rich text payload, including formatting and code block attributes.
    var attributedText: NSAttributedString
    var imageData: Data? // PNG data for images

    var plainText: String {
        attributedText.string
    }

    static let empty = PasteContent(attributedText: NSAttributedString(string: ""))
}
