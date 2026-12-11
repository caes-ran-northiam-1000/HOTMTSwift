import Foundation

#if canImport(UIKit)
import UIKit
typealias PlatformFont = UIFont
#elseif canImport(AppKit)
import AppKit
typealias PlatformFont = NSFont
#endif

struct AttributedStringFactory {
    let baseFont: PlatformFont = .monospacedSystemFont(ofSize: 14, weight: .regular)

    /// Ensures a consistent base font while preserving user formatting.
    func normalized(_ input: NSAttributedString) -> NSAttributedString {
        let mutable = NSMutableAttributedString(attributedString: input)
        mutable.enumerateAttribute(.font, in: NSRange(location: 0, length: mutable.length)) { value, range, _ in
            if value == nil {
                mutable.addAttribute(.font, value: baseFont, range: range)
            }
        }
        return mutable
    }

    func empty() -> NSAttributedString {
        NSAttributedString(string: "", attributes: [.font: baseFont])
    }
}
