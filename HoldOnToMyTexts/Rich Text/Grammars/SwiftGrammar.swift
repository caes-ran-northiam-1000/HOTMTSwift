import Foundation

struct SwiftGrammar: Grammar {
    let rules: [GrammarRule] = [
        GrammarRule(token: .comment, pattern: #"//.*"#),
        GrammarRule(token: .string, pattern: #""(?:\\.|[^"\\])*""#),
        GrammarRule(token: .keyword, pattern: #"\b(?:import|func|let|var|struct|class|enum|if|else|guard|return|switch|case|for|in|while)\b"#),
        GrammarRule(token: .number, pattern: #"\b\d+(\.\d+)?\b"#),
        GrammarRule(token: .type, pattern: #"\b[A-Z][A-Za-z0-9]*\b"#)
    ]
}
