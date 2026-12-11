import Foundation

struct JavaScriptGrammar: Grammar {
    let rules: [GrammarRule] = [
        GrammarRule(token: .comment, pattern: #"//.*"#),
        GrammarRule(token: .string, pattern: #""(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|`[^`]*`"#),
        GrammarRule(token: .keyword, pattern: #"\b(?:const|let|var|function|return|if|else|for|while|class|import|export|async|await)\b"#),
        GrammarRule(token: .number, pattern: #"\b\d+(\.\d+)?\b"#),
        GrammarRule(token: .function, pattern: #"\b[a-zA-Z_$][\w$]*(?=\()"#)
    ]
}
