import SwiftUI

struct RichTextEditorView: View {
    @Binding var text: NSAttributedString

    var body: some View {
        PasteboardBridge(text: $text)
    }
}
