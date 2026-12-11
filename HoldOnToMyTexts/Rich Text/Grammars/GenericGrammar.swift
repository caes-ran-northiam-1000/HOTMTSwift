import Foundation

struct GenericGrammar: Grammar {
    let rules: [GrammarRule] = [
        GrammarRule(token: .string, pattern: #""(?:\\.|[^"\\])*""#),
        GrammarRule(token: .number, pattern: #"\b\d+(\.\d+)?\b"#)
    ]
}
