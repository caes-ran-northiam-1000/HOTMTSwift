import SwiftUI

#if canImport(UIKit)
import UIKit

struct PasteboardBridge: UIViewRepresentable {
    @Binding var text: NSAttributedString
    var importer = PasteboardImporter()

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeUIView(context: Context) -> UITextView {
        let view = UITextView()
        view.isEditable = true
        view.allowsEditingTextAttributes = true
        view.delegate = context.coordinator
        view.attributedText = text
        return view
    }

    func updateUIView(_ uiView: UITextView, context: Context) {
        if uiView.attributedText != text {
            uiView.attributedText = text
        }
    }

    final class Coordinator: NSObject, UITextViewDelegate {
        let parent: PasteboardBridge

        init(_ parent: PasteboardBridge) {
            self.parent = parent
        }

        func textViewDidChange(_ textView: UITextView) {
            parent.text = textView.attributedText
        }

        func textView(_ textView: UITextView,
                      shouldChangeTextIn range: NSRange,
                      replacementText replacement: String) -> Bool {
            // Only intercept pastes: a multi-character insertion from the pasteboard.
            guard replacement.count > 1, UIPasteboard.general.hasStrings || UIPasteboard.general.contains(pasteboardTypes: ["com.apple.flat-rtfd"]) else {
                return true
            }
            let imported = parent.importer.importCurrent()
            textView.textStorage.replaceCharacters(in: range, with: imported)
            parent.text = textView.attributedText
            return false
        }
    }
}

#elseif canImport(AppKit)
import AppKit

struct PasteboardBridge: NSViewRepresentable {
    @Binding var text: NSAttributedString
    var importer = PasteboardImporter()

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeNSView(context: Context) -> NSScrollView {
        let scroll = NSTextView.scrollableTextView()
        guard let view = scroll.documentView as? NSTextView else { return scroll }
        view.isRichText = true
        view.allowsUndo = true
        view.isEditable = true
        view.isSelectable = true
        view.delegate = context.coordinator
        view.textStorage?.setAttributedString(text)
        return scroll
    }

    func updateNSView(_ scroll: NSScrollView, context: Context) {
        guard let view = scroll.documentView as? NSTextView else { return }
        if view.attributedString() != text {
            view.textStorage?.setAttributedString(text)
        }
    }

    final class Coordinator: NSObject, NSTextViewDelegate {
        let parent: PasteboardBridge

        init(_ parent: PasteboardBridge) {
            self.parent = parent
        }

        func textDidChange(_ notification: Notification) {
            guard let view = notification.object as? NSTextView else { return }
            parent.text = view.attributedString()
        }
    }
}
#endif
