import Foundation

#if canImport(UIKit)
import UIKit
typealias PlatformColor = UIColor
#elseif canImport(AppKit)
import AppKit
typealias PlatformColor = NSColor
#endif

enum SyntaxToken: Hashable {
    case keyword, string, comment, number, type, function, plain
}

protocol SyntaxTheme {
    func color(for token: SyntaxToken) -> PlatformColor
}
