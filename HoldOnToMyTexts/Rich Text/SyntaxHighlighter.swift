import Foundation

struct SyntaxHighlighter {
    var theme: SyntaxTheme = LightSyntaxTheme()

    private let grammars: [SyntaxLanguage: Grammar] = [
        .swift: SwiftGrammar(),
        .python: PythonGrammar(),
        .javascript: JavaScriptGrammar()
    ]

    func highlight(_ input: NSAttributedString, language: SyntaxLanguage?) -> NSAttributedString {
        guard let language, language != .plainText else { return input }
        let grammar = grammars[language] ?? GenericGrammar()
        let output = NSMutableAttributedString(attributedString: input)
        let text = input.string
        let fullRange = NSRange(location: 0, length: (text as NSString).length)

        for rule in grammar.rules {
            rule.regex.enumerateMatches(in: text, range: fullRange) { match, _, _ in
                guard let range = match?.range else { return }
                output.addAttribute(.foregroundColor,
                                    value: theme.color(for: rule.token),
                                    range: range)
            }
        }
        return output
    }
}
