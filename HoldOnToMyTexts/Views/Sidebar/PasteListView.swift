import SwiftUI

struct PasteListView: View {
    let pastes: [Paste]
    @Binding var selectedPasteID: UUID?
    let repository: PasteRepository
    let clipboard: ClipboardService
    let pinning: PinningService
    let share: ShareService

    var body: some View {
        ScrollView {
            VStack(spacing: 8) {
                ForEach(pastes) { paste in
                    PasteCardView(
                        viewModel: PasteCardViewModel(
                            paste: paste,
                            repository: repository,
                            clipboard: clipboard,
                            pinning: pinning,
                            share: share
                        ),
                        isSelected: selectedPasteID == paste.id,
                        onTap: { selectedPasteID = paste.id }
                    )
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
        }
    }
}
