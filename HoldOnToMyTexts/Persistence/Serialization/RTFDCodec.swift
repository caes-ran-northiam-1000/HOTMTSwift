import Foundation

/// Low-level RTFD bytes <-> NSAttributedString. Used only by AttributedStringCodec.
struct RTFDCodec {
    func data(from text: NSAttributedString) throws -> Data {
        let range = NSRange(location: 0, length: text.length)
        let attributes: [NSAttributedString.DocumentAttributeKey: Any] = [
            .documentType: NSAttributedString.DocumentType.rtfd
        ]
        return try text.data(from: range, documentAttributes: attributes)
    }

    func attributedString(from data: Data) throws -> NSAttributedString {
        try NSAttributedString(
            data: data,
            options: [.documentType: NSAttributedString.DocumentType.rtfd],
            documentAttributes: nil
        )
    }
}
