import Foundation

struct SearchService {
    /// Case- and diacritic-insensitive match against title and body text.
    func filter(_ pastes: [Paste], query: String) -> [Paste] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return pastes }
        return pastes.filter { paste in
            paste.title.localizedStandardContains(trimmed)
                || paste.content.plainText.localizedStandardContains(trimmed)
        }
    }
}
