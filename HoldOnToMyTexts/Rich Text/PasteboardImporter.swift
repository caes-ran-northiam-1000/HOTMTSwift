import Foundation

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

/// Converts pasteboard contents into attributed text.
struct PasteboardImporter {
    func importCurrent() -> NSAttributedString {
        #if canImport(UIKit)
        if let rtfd = UIPasteboard.general.data(forPasteboardType: "com.apple.flat-rtfd"),
           let decoded = decode(rtfd, type: .rtfd) {
            return decoded
        }
        return NSAttributedString(string: UIPasteboard.general.string ?? "")
        #elseif canImport(AppKit)
        let pasteboard = NSPasteboard.general
        if let rtf = pasteboard.data(forType: .rtf),
           let decoded = decode(rtf, type: .rtf) {
            return decoded
        }
        return NSAttributedString(string: pasteboard.string(forType: .string) ?? "")
        #endif
    }

    private func decode(_ data: Data, type: NSAttributedString.DocumentType) -> NSAttributedString? {
        try? NSAttributedString(
            data: data,
            options: [.documentType: type],
            documentAttributes: nil
        )
    }
}
