import Foundation

struct DarkSyntaxTheme: SyntaxTheme {
    func color(for token: SyntaxToken) -> PlatformColor {
        switch token {
        case .keyword: .systemPink
        case .string: .systemOrange
        case .comment: .systemGray
        case .number: .systemCyan
        case .type: .systemMint
        case .function: .systemIndigo
        case .plain: .labelColor
        }
    }
}
