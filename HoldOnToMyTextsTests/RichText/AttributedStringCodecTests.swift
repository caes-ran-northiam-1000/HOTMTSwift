import XCTest
@testable import HoldOnToMyTexts

final class AttributedStringCodecTests: XCTestCase {

    func testRoundTripPreservesBoldAttribute() throws {
        let original = NSMutableAttributedString(string: "Bold")
        original.addAttribute(.font,
                              value: NSFont.boldSystemFont(ofSize: 14),
                              range: NSRange(location: 0, length: 4))

        let data = try AttributedStringCodec().encode(original)
        let decoded = try AttributedStringCodec().decode(data)

        XCTAssertEqual(decoded.string, "Bold")
        let font = decoded.attribute(.font, at: 0, effectiveRange: nil) as? NSFont
        XCTAssertEqual(font?.fontDescriptor.symbolicTraits.contains(.bold), true)
    }

    func testEmptyStringRoundTrip() throws {
        let original = NSAttributedString(string: "")
        let data = try AttributedStringCodec().encode(original)
        let decoded = try AttributedStringCodec().decode(data)

        XCTAssertEqual(decoded.length, 0)
    }
}
