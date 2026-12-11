import SwiftUI

struct PasteCardView: View {
    @State var viewModel: PasteCardViewModel
    let isSelected: Bool
    let onTap: () -> Void
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                // ID indicator
                Text("#\(String(viewModel.paste.id.uuidString.prefix(4)))")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(.quaternary, in: RoundedRectangle(cornerRadius: 4))

                Spacer()

                // Type indicator
                if let language = viewModel.paste.metadata.language {
                    Text(language.displayName)
                        .font(.caption2)
                        .foregroundStyle(.blue)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(.blue.opacity(0.1), in: RoundedRectangle(cornerRadius: 4))
                } else {
                    Text("Text")
                        .font(.caption2)
                        .foregroundStyle(.green)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(.green.opacity(0.1), in: RoundedRectangle(cornerRadius: 4))
                }

                // Pin indicator
                if viewModel.paste.metadata.isPinned {
                    Image(systemName: "pin.fill")
                        .foregroundStyle(.orange)
                        .font(.caption)
                }
            }

            // Title with time
            HStack {
                Text(viewModel.paste.title.isEmpty ? "Untitled" : viewModel.paste.title)
                    .font(.caption.weight(.medium))
                    .lineLimit(1)
                Spacer()
                Text(formatTime(viewModel.paste.metadata.modifiedAt))
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }

            // Preview text
            if isExpanded {
                Text(viewModel.previewText)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(3)
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(.quaternary.opacity(0.5))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(.separator.opacity(0.5), lineWidth: 1)
        )
        .onTapGesture {
            onTap()
        }
        .contextMenu {
            PasteCardContextMenu(viewModel: viewModel)
        }
        .sheet(isPresented: $viewModel.isShowingRename) {
            RenameSheet(
                currentTitle: viewModel.paste.title,
                onCommit: { newTitle in
                    Task {
                        await viewModel.rename(to: newTitle)
                    }
                }
            )
        }
        .alert("Delete this paste?", isPresented: $viewModel.isShowingDeleteConfirm) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                Task {
                    await viewModel.confirmDelete()
                    NotificationCenter.default.post(name: .pasteDeleted, object: nil)
                }
            }
        } message: {
            Text("This action cannot be undone.")
        }
    }

    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}
