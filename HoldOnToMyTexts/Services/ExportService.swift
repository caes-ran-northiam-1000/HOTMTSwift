import Foundation

/// Writes a paste to a temporary file in the requested format and returns its URL.
struct ExportService {
    private let codec = AttributedStringCodec()

    func write(_ paste: Paste, as format: ExportFormat) async throws -> URL {
        let filename = sanitizedFilename(for: paste.title)
        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent(filename)
            .appendingPathExtension(fileExtension(for: format))

        let data: Data
        switch format {
        case .plainText:
            data = Data(paste.content.plainText.utf8)
        case .rtf:
            data = try paste.content.attributedText.data(
                from: NSRange(location: 0, length: paste.content.attributedText.length),
                documentAttributes: [.documentType: NSAttributedString.DocumentType.rtf]
            )
        case .markdown:
            data = Data(markdown(for: paste).utf8)
        }

        try data.write(to: url, options: .atomic)
        return url
    }

    private func fileExtension(for format: ExportFormat) -> String {
        switch format {
        case .plainText: "txt"
        case .rtf: "rtf"
        case .markdown: "md"
        }
    }

    private func markdown(for paste: Paste) -> String {
        "# \(paste.title)\n\n\(paste.content.plainText)\n"
    }

    private func sanitizedFilename(for title: String) -> String {
        let cleaned = title
            .components(separatedBy: CharacterSet(charactersIn: "/\\:*?\"<>|"))
            .joined(separator: "-")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        return cleaned.isEmpty ? "Untitled" : cleaned
    }
}
