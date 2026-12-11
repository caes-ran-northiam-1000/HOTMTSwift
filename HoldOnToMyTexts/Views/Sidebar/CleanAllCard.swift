import SwiftUI

struct CleanAllCard: View {
    let repository: PasteRepository
    let onCleaned: () -> Void
    @State private var showingAlert = false

    var body: some View {
        Button(action: { showingAlert = true }) {
            VStack(spacing: 6) {
                Image(systemName: "trash.fill")
                    .font(.system(size: 20))
                    .foregroundStyle(.red)

                Text("Clean it all")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)

                Text("Move all to bin")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: 140)
            .padding(.vertical, 12)
            .padding(.horizontal, 8)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(.red.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(.red.opacity(0.3), lineWidth: 1.5)
                    )
            )
        }
        .buttonStyle(.plain)
        .alert("Move all cards to bin?", isPresented: $showingAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Move to Bin", role: .destructive) {
                Task {
                    await moveToBin()
                }
            }
        } message: {
            Text("All current cards will be moved to the bin and will be permanently deleted after 72 hours.")
        }
    }

    private func moveToBin() async {
        // Get all pastes and move them to bin
        let allPastes = try? await repository.fetchAll()
        for paste in allPastes ?? [] {
            try? await BinService.shared.moveToBin(paste, repository: repository)
        }
        onCleaned()
        NotificationCenter.default.post(name: .pasteDeleted, object: nil)
    }
}
