import SwiftUI

struct PasteCardContextMenu: View {
    let viewModel: PasteCardViewModel

    var body: some View {
        ForEach(PasteAction.allCases) { action in
            if action == .delete {
                Divider()
            }
            Button(role: action.isDestructive ? .destructive : nil) {
                Task { await viewModel.perform(action) }
            } label: {
                Label(action.title, systemImage: action.systemImage)
            }
        }
    }
}
