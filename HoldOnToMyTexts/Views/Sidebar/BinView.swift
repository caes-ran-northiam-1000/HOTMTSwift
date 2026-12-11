import SwiftUI

struct BinView: View {
    let repository: PasteRepository
    let onRestore: () -> Void
    @State private var binItems: [Paste] = []

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Image(systemName: "trash.fill")
                    .foregroundStyle(.secondary)
                Text("Bin")
                    .font(.headline)
                Spacer()
                Text("Auto-cleanup: 72h")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(.ultraThinMaterial)

            Divider()

            if binItems.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "trash")
                        .font(.largeTitle)
                        .foregroundStyle(.tertiary)
                    Text("Bin is empty")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    VStack(spacing: 8) {
                        ForEach(binItems) { item in
                            BinItemCard(item: item, repository: repository) {
                                // Refresh the bin list after restore
                                loadBinItems()
                                onRestore()
                            }
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                }
            }
        }
        .onAppear {
            loadBinItems()
        }
    }

    private func loadBinItems() {
        Task {
            binItems = (try? await repository.fetchBin()) ?? []
        }
    }
}

struct BinItemCard: View {
    let item: Paste
    let repository: PasteRepository
    let onRestore: () -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title.isEmpty ? "Untitled" : item.title)
                    .font(.caption.weight(.medium))
                Text(timeRemaining(item.metadata.deletedAt))
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }
            Spacer()
            Button("Restore") {
                Task {
                    try? await repository.restoreFromBin(id: item.id)
                    onRestore()
                }
            }
            .font(.caption)
            .buttonStyle(.bordered)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(.quaternary.opacity(0.5))
        )
    }

    private func timeRemaining(_ deletedAt: Date?) -> String {
        guard let deletedAt = deletedAt else { return "" }
        let hoursRemaining = 72 - Int(Date().timeIntervalSince(deletedAt) / 3600)
        return "\(max(0, hoursRemaining))h remaining"
    }
}
