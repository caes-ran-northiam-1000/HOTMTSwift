import XCTest
@testable import HoldOnToMyTexts

@MainActor
final class PasteRepositoryTests: XCTestCase {

    func testSaveThenFetchReturnsSamePaste() async throws {
        let repository = try PasteRepository.inMemory()
        let paste = Paste.fixture(title: "Saved")

        try await repository.save(paste)
        let fetched = try await repository.fetch(id: paste.id)

        XCTAssertEqual(fetched.title, "Saved")
    }

    func testDeleteRemovesPaste() async throws {
        let paste = Paste.fixture()
        let repository = try PasteRepository.inMemory(seed: [paste])

        try await repository.delete(id: paste.id)
        let all = try await repository.fetchAll()

        XCTAssertFalse(all.contains { $0.id == paste.id })
    }
}
