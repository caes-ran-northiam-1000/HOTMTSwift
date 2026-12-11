import Foundation
import Observation

@Observable
@MainActor
final class PasteListViewModel {
    private(set) var pastes: [Paste] = []
    var searchText: String = ""
    var sortOrder: SortOrder = .recentlyModified
    var errorMessage: String?

    private let repository: PasteRepository
    private let search: SearchService

    init(repository: PasteRepository, search: SearchService) {
        self.repository = repository
        self.search = search
    }

    var visiblePastes: [Paste] {
        let filtered = search.filter(pastes, query: searchText)
        return sorted(filtered)
    }

    func load() async {
        do {
            pastes = try await repository.fetchAll()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func sorted(_ items: [Paste]) -> [Paste] {
        items.sorted { lhs, rhs in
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
