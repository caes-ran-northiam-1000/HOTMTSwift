import Foundation

extension Date {
    /// Short relative phrase such as "2 min ago" or "Yesterday".
    var relativeShortDescription: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: self, relativeTo: .now)
    }
}
