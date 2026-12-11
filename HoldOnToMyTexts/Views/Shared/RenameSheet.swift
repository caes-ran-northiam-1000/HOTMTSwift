import SwiftUI

struct RenameSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var draft: String
    let onCommit: (String) -> Void

    init(currentTitle: String, onCommit: @escaping (String) -> Void) {
        _draft = State(initialValue: currentTitle)
        self.onCommit = onCommit
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Rename Paste").font(.headline)
            TextField("Title", text: $draft)
                .textFieldStyle(.roundedBorder)
            HStack {
                Spacer()
                Button("Cancel") { dismiss() }
                Button("Rename") {
                    onCommit(draft)
                    dismiss()
                }
                .keyboardShortcut(.defaultAction)
                .disabled(draft.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
        .padding()
        .frame(minWidth: 320)
    }
}
