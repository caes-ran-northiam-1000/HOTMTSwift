import Foundation

enum SyntaxLanguage: String, CaseIterable, Codable, Identifiable {
    case plainText
    case swift
    case python
    case javascript
    case json
    case markdown
    case image

    var id: Self { self }

    var displayName: String {
        switch self {
        case .plainText: "Plain Text"
        case .swift: "Swift"
        case .python: "Python"
        case .javascript: "JavaScript"
        case .json: "JSON"
        case .markdown: "Markdown"
        case .image: "Image"
        }
    }
}
