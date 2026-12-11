import XCTest

final class PasteCardActionsUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testContextMenuShowsAllActions() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-UITestSeedPastes"]
        app.launch()

        let firstCard = app.outlines.cells.firstMatch
        XCTAssertTrue(firstCard.waitForExistence(timeout: 2))
        firstCard.rightClick()

        for title in ["Copy", "Share", "Pin", "Rename", "Delete"] {
            XCTAssertTrue(app.menuItems[title].exists, "Missing menu item: \(title)")
        }
    }
}
