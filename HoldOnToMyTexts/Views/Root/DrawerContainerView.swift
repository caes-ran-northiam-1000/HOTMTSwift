import SwiftUI

struct DrawerContainerView<Sidebar: View, Detail: View>: View {
    @Binding var isOpen: Bool
    @ViewBuilder let sidebar: () -> Sidebar
    @ViewBuilder let detail: () -> Detail

    private let drawerWidth: CGFloat = 300

    var body: some View {
        HStack(spacing: 0) {
            if isOpen {
                sidebar()
                    .frame(width: drawerWidth)
                    .transition(.move(edge: .leading))
                Divider()
            }
            detail()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .animation(.snappy, value: isOpen)
    }
}
