import XCTest
@testable import HoldOnToMyTexts

@MainActor
final class PasteRecordMapperTests: XCTestCase {

    func testMappingRoundTripPreservesTitleAndPinState() throws {
        let original = Paste.fixture(title: "Mapped", isPinned: true)

        let record = try PasteRecordMapper().record(from: original)
        let restored = try PasteRecordMapper().paste(from: record)

        XCTAssertEqual(restored.title, "Mapped")
        XCTAssertTrue(restored.metadata.isPinned)
    }
}
