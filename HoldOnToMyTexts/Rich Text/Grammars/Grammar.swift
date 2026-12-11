import Foundation

struct GrammarRule {
    let token: SyntaxToken
    let regex: NSRegularExpression

    init(token: SyntaxToken, pattern: String) {
        self.token = token
        // Patterns are compile-time constants in the grammars, so a force-try is acceptable here.
        self.regex = try! NSRegularExpression(pattern: pattern, options: [.anchorsMatchLines])
    }
}

protocol Grammar {
    var rules: [GrammarRule] { get }
}
