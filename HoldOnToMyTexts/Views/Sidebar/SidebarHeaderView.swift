import SwiftUI

struct SidebarHeaderView: View {
    let viewModel: SidebarViewModel
    @Binding var showingBin: Bool
    @Binding var searchText: String

    var body: some View {
        HStack(spacing: 12) {
            Text("PasteToMeApp")
                .font(.headline)
                .foregroundStyle(.primary)

            Spacer()

            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                    .font(.caption)
                TextField("Search", text: $searchText)
                    .textFieldStyle(.plain)
                    .font(.caption)
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 6)
            .background(.quaternary, in: RoundedRectangle(cornerRadius: 6))
            .frame(width: 140)

            Button(action: { showingBin.toggle() }) {
                Image(systemName: showingBin ? "folder" : "trash")
                    .font(.title3)
                    .foregroundStyle(showingBin ? .blue : .secondary)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.ultraThinMaterial)
    }
}
