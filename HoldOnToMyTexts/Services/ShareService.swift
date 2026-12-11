import Foundation

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

struct ShareService {
    /// Presents the system share sheet for a paste's plain text.
    @MainActor
    func present(for paste: Paste) {
        present(items: [paste.content.plainText])
    }

    /// Presents the system share sheet for an exported file.
    @MainActor
    func present(fileURL: URL) {
        present(items: [fileURL])
    }

    @MainActor
    private func present(items: [Any]) {
        #if canImport(UIKit)
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let root = scene.windows.first?.rootViewController else { return }
        let controller = UIActivityViewController(activityItems: items, applicationActivities: nil)
        root.present(controller, animated: true)
        #elseif canImport(AppKit)
        guard let window = NSApp.keyWindow, let view = window.contentView else { return }
        let picker = NSSharingServicePicker(items: items)
        picker.show(relativeTo: .zero, of: view, preferredEdge: .minY)
        #endif
    }
}
