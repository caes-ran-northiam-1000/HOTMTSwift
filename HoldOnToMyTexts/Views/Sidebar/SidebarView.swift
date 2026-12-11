import SwiftUI

struct SidebarView: View {
    @Environment(AppEnvironment.self) private var environment
    let viewModel: SidebarViewModel
    @Binding var selectedPasteID: UUID?
    @Binding var showingBin: Bool
    @State private var listViewModel: PasteListViewModel?
    @State private var filterType: FilterType = .all
    @State private var sortOrder: SortOrder = .recentlyModified
    @State private var searchText = ""

    var body: some View {
        VStack(spacing: 0) {
            SidebarHeaderView(viewModel: viewModel, showingBin: $showingBin, searchText: $searchText)

            // Action cards row
            HStack(spacing: 8) {
                ClickToPasteCard(
                    selectedPasteID: $selectedPasteID,
                    repository: environment.repository,
                    onPasteCreated: {
                        Task { @MainActor in
                            await listViewModel?.load()
                        }
                    }
                )
                CleanAllCard(
                    repository: environment.repository,
                    onCleaned: {
                        Task { @MainActor in
                            await listViewModel?.load()
                        }
                    }
                )
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)

            // Filter and Sort controls
            HStack {
                HStack(spacing: 8) {
                    Text("Cards (\(filteredPastes.count) total)")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Menu {
                        ForEach(FilterType.allCases) { type in
                            Button(type.displayName) { filterType = type }
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Text(filterType.displayName)
                                .font(.caption)
                            Image(systemName: "chevron.down")
                                .font(.caption2)
                        }
                        .foregroundStyle(.secondary)
                    }
                }

                Spacer()

                Menu {
                    ForEach(SortOrder.allCases) { order in
                        Button(order.displayName) {
                            sortOrder = order
                        }
                    }
                } label: {
                    Image(systemName: "arrow.up.arrow.down")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)

            if showingBin {
                BinView(
                    repository: environment.repository,
                    onRestore: {
                        Task { @MainActor in
                            await listViewModel?.load()
                        }
                    }
                )
            } else {
                PasteListView(
                    pastes: filteredPastes,
                    selectedPasteID: $selectedPasteID,
                    repository: environment.repository,
                    clipboard: environment.clipboard,
                    pinning: environment.pinning,
                    share: environment.share
                )
            }
        }
        .task {
            if listViewModel == nil {
                listViewModel = PasteListViewModel(
                    repository: environment.repository,
                    search: environment.search
                )
            }
            await listViewModel?.load()
        }
        .onReceive(NotificationCenter.default.publisher(for: .pasteCreated)) { _ in
            Task { @MainActor in
                await listViewModel?.load()
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: .pasteDeleted)) { _ in
            Task { @MainActor in
                await listViewModel?.load()
            }
        }
    }

    private var filteredPastes: [Paste] {
        guard let pastes = listViewModel?.pastes else { return [] }

        var filtered: [Paste]

        switch filterType {
        case .all:
            filtered = pastes
        case .text:
            filtered = pastes.filter { $0.metadata.language != .image }
        case .image:
            filtered = pastes.filter { $0.metadata.language == .image }
        }

        // Apply search filter
        if !searchText.isEmpty {
            filtered = filtered.filter { paste in
                paste.title.localizedCaseInsensitiveContains(searchText) ||
                paste.content.plainText.localizedCaseInsensitiveContains(searchText)
            }
        }

        return sortPastes(filtered)
    }

    private func sortPastes(_ items: [Paste]) -> [Paste] {
        items.sorted { lhs, rhs in
            // Pinned items always first
            if lhs.metadata.isPinned != rhs.metadata.isPinned {
                return lhs.metadata.isPinned
            }

            switch sortOrder {
            case .recentlyModified:
                return lhs.metadata.modifiedAt > rhs.metadata.modifiedAt
            case .recentlyCreated:
                return lhs.metadata.createdAt > rhs.metadata.createdAt
            case .alphabetical:
                return lhs.title.localizedCaseInsensitiveCompare(rhs.title) == .orderedAscending
            }
        }
    }
}

enum FilterType: String, CaseIterable, Identifiable {
    case all
    case text
    case image

    var id: Self { self }

    var displayName: String {
        switch self {
        case .all: "All"
        case .text: "Text"
        case .image: "Image"
        }
    }
}
