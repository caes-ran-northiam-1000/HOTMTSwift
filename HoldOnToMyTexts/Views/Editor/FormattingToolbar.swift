import SwiftUI

struct FormattingToolbar: View {
    var body: some View {
        HStack(spacing: 12) {
            Button { } label: { Image(systemName: "bold") }
            Button { } label: { Image(systemName: "italic") }
            Button { } label: { Image(systemName: "underline") }
            Button { } label: { Image(systemName: "chevron.left.forwardslash.chevron.right") }
        }
        .buttonStyle(.borderless)
    }
}
