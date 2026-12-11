import Foundation

extension NSAttributedString {
    /// Encodes the receiver as RTFD data using the shared codec.
    func rtfdData() throws -> Data {
        try AttributedStringCodec().encode(self)
    }

    /// Creates an attributed string from RTFD data using the shared codec.
    convenience init(rtfdData: Data) throws {
        let decoded = try AttributedStringCodec().decode(rtfdData)
        self.init(attributedString: decoded)
    }
}
