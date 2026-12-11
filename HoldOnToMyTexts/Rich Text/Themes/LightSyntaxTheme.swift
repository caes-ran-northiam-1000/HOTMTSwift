import Foundation

struct LightSyntaxTheme: SyntaxTheme {
    func color(for token: SyntaxToken) -> PlatformColor {
        switch token {
        case .keyword: .systemPink
        case .string: .systemRed
        case .comment: .systemGreen
        case .number: .systemBlue
        case .type: .systemTeal
        case .function: .systemPurple
        case .plain: .labelColor
        }
    }
}
