import XCTest
@testable import HoldOnToMyTexts

@MainActor
final class PasteEditorViewModelTests: XCTestCase {

    func testUpdateContentBumpsModifiedDate() throws {
        let original = Paste.fixture(modifiedAt: .distantPast)
        let viewModel = PasteEditorViewModel(paste: original,
                                             repository: try .inMemory(seed: [original]),
                                             highlighter: SyntaxHighlighter())

        viewModel.updateContent(NSAttributedString(string: "new text"))

        XCTAssertGreaterThan(viewModel.paste.metadata.modifiedAt, original.metadata.modifiedAt)
        XCTAssertEqual(viewModel.paste.content.plainText, "new text")
    }

    func testRenameUpdatesTitle() throws {
        let original = Paste.fixture(title: "Old")
        let viewModel = PasteEditorViewModel(paste: original,
                                             repository: try .inMemory(seed: [original]),
                                             highlighter: SyntaxHighlighter())

        viewModel.rename(to: "New")

        XCTAssertEqual(viewModel.paste.title, "New")
    }

    func testRehighlightKeepsPlainText() throws {
        var paste = Paste.fixture()
        paste.metadata.language = .swift
        paste.content.attributedText = NSAttributedString(string: "let x = 1")
        let viewModel = PasteEditorViewModel(paste: paste,
                                             repository: try .inMemory(seed: [paste]),
                                             highlighter: SyntaxHighlighter())

        viewModel.rehighlight()

        XCTAssertEqual(viewModel.paste.content.plainText, "let x = 1")
    }
}
