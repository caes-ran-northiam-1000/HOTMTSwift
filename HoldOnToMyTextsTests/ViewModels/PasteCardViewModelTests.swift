import XCTest
@testable import HoldOnToMyTexts

@MainActor
final class PasteCardViewModelTests: XCTestCase {

    func testPreviewTextIsTruncated() throws {
        let longText = String(repeating: "a", count: 500)
        var paste = Paste.fixture()
        paste.content.attributedText = NSAttributedString(string: longText)
        let viewModel = makeViewModel(for: paste)

        XCTAssertEqual(viewModel.previewText.count, 120)
    }

    func testRenameActionOpensRenameSheet() async throws {
        let viewModel = makeViewModel(for: .fixture())

        await viewModel.perform(.rename)

        XCTAssertTrue(viewModel.isShowingRename)
    }

    func testDeleteActionOpensConfirmation() async throws {
        let viewModel = makeViewModel(for: .fixture())

        await viewModel.perform(.delete)

        XCTAssertTrue(viewModel.isShowingDeleteConfirm)
    }

    private func makeViewModel(for paste: Paste) throws -> PasteCardViewModel {
        PasteCardViewModel(paste: paste,
                           repository: try .inMemory(seed: [paste]),
                           clipboard: ClipboardService(),
                           pinning: PinningService(repository: try .inMemory(seed: [paste])),
                           share: ShareService())
    }
}
