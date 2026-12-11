import Foundation

extension Paste {
    /// Test and preview helper. Produces a Paste with sensible defaults.
    static func fixture(
        id: UUID = UUID(),
        title: String = "Sample paste",
        text: String = "print(\"hello\")",
        createdAt: Date = .now,
        modifiedAt: Date = .now,
        isPinned: Bool = false,
        language: SyntaxLanguage? = nil,
        deletedAt: Date? = nil
    ) -> Paste {
        Paste(
            id: id,
            title: title,
            content: PasteContent(attributedText: NSAttributedString(string: text)),
            metadata: PasteMetadata(
                createdAt: createdAt,
                modifiedAt: modifiedAt,
                isPinned: isPinned,
                language: language,
                deletedAt: deletedAt
            )
        )
    }
}
