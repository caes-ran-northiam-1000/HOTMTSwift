import XCTest
@testable import HoldOnToMyTexts

@MainActor
final class PasteListViewModelTests: XCTestCase {

    func testVisiblePastesSortsPinnedFirst() throws {
        let pinned = Paste.fixture(title: "B", isPinned: true, modifiedAt: .now.addingTimeInterval(-100))
        let recent = Paste.fixture(title: "A", isPinned: false, modifiedAt: .now)
        let viewModel = PasteListViewModel(repository: try .inMemory(seed: [recent, pinned]),
                                           search: SearchService())
        viewModel.pastes = [recent, pinned]

        XCTAssertEqual(viewModel.visiblePastes.first?.id, pinned.id)
    }

    func testSearchFiltersByTitle() throws {
        let swift = Paste.fixture(title: "Swift snippet")
        let python = Paste.fixture(title: "Python script")
        let viewModel = PasteListViewModel(repository: try .inMemory(seed: [swift, python]),
                                           search: SearchService())
        viewModel.pastes = [swift, python]
        viewModel.searchText = "swift"

        XCTAssertEqual(viewModel.visiblePastes.map(\.id), [swift.id])
    }

    func testAlphabeticalSortOrder() throws {
        let beta = Paste.fixture(title: "beta")
        let alpha = Paste.fixture(title: "Alpha")
        let viewModel = PasteListViewModel(repository: try .inMemory(seed: [beta, alpha]),
                                           search: SearchService())
        viewModel.pastes = [beta, alpha]
        viewModel.sortOrder = .alphabetical

        XCTAssertEqual(viewModel.visiblePastes.map(\.title), ["Alpha", "beta"])
    }
}
