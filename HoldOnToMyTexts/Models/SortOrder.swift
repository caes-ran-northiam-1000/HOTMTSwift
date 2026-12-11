import Foundation

enum SortOrder: String, CaseIterable, Identifiable {
    case recentlyModified
    case recentlyCreated
    case alphabetical

    var id: Self { self }

    var displayName: String {
        switch self {
        case .recentlyModified: "Recently Modified"
        case .recentlyCreated: "Recently Created"
        case .alphabetical: "Alphabetical"
        }
    }
}
