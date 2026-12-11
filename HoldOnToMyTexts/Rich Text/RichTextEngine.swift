import Foundation

/// Coordinates import, highlighting, and normalization of rich text.
struct RichTextEngine {
    let highlighter: SyntaxHighlighter
    let importer: PasteboardImporter
    let factory: AttributedStringFactory

    init(highlighter: SyntaxHighlighter = SyntaxHighlighter(),
         importer: PasteboardImporter = PasteboardImporter(),
         factory: AttributedStringFactory = AttributedStringFactory()) {
        self.highlighter = highlighter
        self.importer = importer
        self.factory = factory
    }

    func normalize(_ input: NSAttributedString) -> NSAttributedString {
        factory.normalized(input)
    }

    func highlight(_ input: NSAttributedString, language: SyntaxLanguage?) -> NSAttributedString {
        highlighter.highlight(input, language: language)
    }
}
