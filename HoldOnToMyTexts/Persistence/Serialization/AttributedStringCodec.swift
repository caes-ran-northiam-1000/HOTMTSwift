import Foundation

/// Public serialization boundary for rich text. Callers never touch RTFDCodec directly.
struct AttributedStringCodec {
    private let rtfd = RTFDCodec()

    func encode(_ text: NSAttributedString) throws -> Data {
        try rtfd.data(from: text)
    }

    func decode(_ data: Data) throws -> NSAttributedString {
        try rtfd.attributedString(from: data)
    }
}
