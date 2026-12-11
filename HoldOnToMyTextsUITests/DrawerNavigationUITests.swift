import XCTest

final class DrawerNavigationUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testToggleDrawerHidesSidebar() throws {
        let app = XCUIApplication()
        app.launch()

        let header = app.staticTexts["Recent Pastes"]
        XCTAssertTrue(header.waitForExistence(timeout: 2))

        app.typeKey("s", modifierFlags: [.command, .control])

        XCTAssertFalse(header.waitForExistence(timeout: 1))
    }
}
