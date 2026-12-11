import Foundation
import Observation

@Observable
@MainActor
final class ShareExportViewModel {
    var selectedFormat: ExportFormat = .plainText
    private(set) var isExporting = false
    var errorMessage: String?

    private let export: ExportService
    private let share: ShareService

    init(export: ExportService, share: ShareService) {
        self.export = export
        self.share = share
    }

    func exportAndShare(_ paste: Paste) async {
        isExporting = true
        defer { isExporting = false }
        do {
            let url = try await export.write(paste, as: selectedFormat)
            share.present(fileURL: url)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

enum ExportFormat: String, CaseIterable, Identifiable {
    case plainText
    case rtf
    case markdown

    var id: Self { self }
}
