import Foundation

struct LanguageDetector {
    private let signatures: [(SyntaxLanguage, [String])] = [
        (.swift, ["import SwiftUI", "import Foundation", "func ", "struct ", "let ", "var "]),
        (.python, ["def ", "import os", "elif ", "print("]),
        (.javascript, ["function ", "const ", "=> {", "console.log"]),
        (.json, ["\"", ":", "{", "}"])
    ]

    /// Returns the best-matching language, or nil when nothing matches confidently.
    func detect(in text: String) -> SyntaxLanguage? {
        let scores = signatures.map { language, markers in
            (language, markers.filter { text.contains($0) }.count)
        }
        guard let best = scores.max(by: { $0.1 < $1.1 }), best.1 >= 2 else { return nil }
        return best.0
    }
}
