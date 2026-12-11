import XCTest
@testable import HoldOnToMyTexts

final class SyntaxHighlighterTests: XCTestCase {

    func testPlainTextIsUnchanged() {
        let input = NSAttributedString(string: "hello world")
        let output = SyntaxHighlighter().highlight(input, language: .plainText)

        XCTAssertEqual(output.string, input.string)
        XCTAssertNil(output.attribute(.foregroundColor, at: 0, effectiveRange: nil))
    }

    func testSwiftKeywordGetsColor() {
        let input = NSAttributedString(string: "let x = 1")
        let output = SyntaxHighlighter().highlight(input, language: .swift)

        XCTAssertNotNil(output.attribute(.foregroundColor, at: 0, effectiveRange: nil))
    }

    func testNilLanguageLeavesInputAlone() {
        let input = NSAttributedString(string: "let x = 1")
        let output = SyntaxHighlighter().highlight(input, language: nil)

        XCTAssertEqual(output, input)
    }
}
