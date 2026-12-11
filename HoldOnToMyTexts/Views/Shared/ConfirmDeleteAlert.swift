import SwiftUI

extension View {
    func confirmDeleteAlert(
        isPresented: Binding<Bool>,
        onConfirm: @escaping () -> Void
    ) -> some View {
        alert("Delete this paste?", isPresented: isPresented) {
            Button("Delete", role: .destructive, action: onConfirm)
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("This action cannot be undone.")
        }
    }
}
