import Foundation

enum PasteAction: CaseIterable, Identifiable {
    case copy
    case share
    case pin
    case rename
    case delete

    var id: Self { self }

    var title: String {
        switch self {
        case .copy: "Copy"
        case .share: "Share"
        case .pin: "Pin"
        case .rename: "Rename"
        case .delete: "Delete"
        }
    }

    var systemImage: String {
        switch self {
        case .copy: "doc.on.doc"
        case .share: "square.and.arrow.up"
        case .pin: "pin"
        case .rename: "pencil"
        case .delete: "trash"
        }
    }

    var isDestructive: Bool {
        self == .delete
    }
}
