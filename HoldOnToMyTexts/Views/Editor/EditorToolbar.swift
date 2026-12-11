import SwiftUI

struct EditorToolbar: View {
    @State var viewModel: PasteEditorViewModel

    var body: some View {
        HStack(spacing: 8) {
            ToolbarButton(title: "Rich", icon: "textformat", isActive: viewModel.isRichModeEnabled) {
                viewModel.isRichModeEnabled.toggle()
            }
            ToolbarButton(title: "B", icon: "bold") {
                viewModel.toggleBold()
            }
            ToolbarButton(title: "I", icon: "italic") {
                viewModel.toggleItalic()
            }
            ToolbarButton(title: "Code", icon: "chevron.left.forwardslash.chevron.right") {
                viewModel.toggleCode()
            }
            ToolbarButton(title: "Clear", icon: "trash") {
                viewModel.clear()
            }
            ToolbarButton(title: "Undo", icon: "arrow.uturn.backward") {
                viewModel.undo()
            }
            ToolbarButton(title: "Redo", icon: "arrow.uturn.forward") {
                viewModel.redo()
            }

            Spacer()

            if viewModel.isSaving {
                ProgressView()
                    .controlSize(.small)
            } else {
                Text("Saved ✓")
                    .font(.caption)
                    .foregroundStyle(.green)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(.quaternary.opacity(0.5))
    }
}

struct ToolbarButton: View {
    let title: String
    let icon: String
    var isActive: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption.weight(.medium))
                .foregroundStyle(isActive ? Color.accentColor : Color.primary)
        }
        .buttonStyle(.bordered)
        .background(isActive ? Color.accentColor.opacity(0.2) : Color.clear)
    }
}
