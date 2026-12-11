import SwiftUI

extension View {
    /// Applies the standard drawer width and separator styling used by the sidebar.
    func drawerStyle(width: CGFloat = 300) -> some View {
        self
            .frame(width: width)
            .background(.regularMaterial)
    }
}
