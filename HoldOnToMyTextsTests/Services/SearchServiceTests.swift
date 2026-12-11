import XCTest
@testable import HoldOnToMyTexts

final class SearchServiceTests: XCTestCase {

    func testEmptyQueryReturnsAllPastes() {
        let pastes = [Paste.fixture(title: "One"), Paste.fixture(title: "Two")]

        let result = SearchService().filter(pastes, query: "")

        XCTAssertEqual(result.count, 2)
    }

    func testQueryMatchesBodyText() {
        var match = Paste.fixture(title: "Untitled")
        match.content.attributedText = NSAttributedString(string: "contains needle")
        let miss = Paste.fixture(title: "Other")

        let result = SearchService().filter([match, miss], query: "needle")

        XCTAssertEqual(result.map(\.id), [match.id])
    }
}
