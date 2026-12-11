import Foundation

@MainActor
enum PreviewPersistence {
    /// A repository seeded with sample pastes for SwiftUI previews.
    static let repository: PasteRepository = {
        try! .inMemory(seed: [
            .fixture(title: "Swift snippet", text: "let x = 1", isPinned: true, language: .swift),
            .fixture(title: "Python script", text: "def run():\n    pass", language: .python),
            .fixture(title: "Meeting notes", text: "Remember to follow up.")
        ])
    }()

    static let environment = AppEnvironment(inMemory: true)
}
