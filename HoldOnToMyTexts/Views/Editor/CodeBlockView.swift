import SwiftUI

struct CodeBlockView: View {
    let code: String
    let language: SyntaxLanguage?

    var body: some View {
        ScrollView(.horizontal) {
            Text(code)
                .font(.system(.body, design: .monospaced))
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(.quaternary, in: RoundedRectangle(cornerRadius: 8))
        .overlay(alignment: .topTrailing) {
            if let language {
                Text(language.displayName)
                    .font(.caption2)
                    .padding(4)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
