import Foundation

struct PythonGrammar: Grammar {
    let rules: [GrammarRule] = [
        GrammarRule(token: .comment, pattern: #"#.*"#),
        GrammarRule(token: .string, pattern: #""(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'"#),
        GrammarRule(token: .keyword, pattern: #"\b(?:def|class|import|from|return|if|elif|else|for|in|while|try|except|with|as|lambda)\b"#),
        GrammarRule(token: .number, pattern: #"\b\d+(\.\d+)?\b"#),
        GrammarRule(token: .function, pattern: #"\b[a-z_][A-Za-z0-9_]*(?=\()"#)
    ]
}
