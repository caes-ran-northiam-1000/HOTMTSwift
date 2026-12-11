import Foundation

@MainActor
final class BinService {
    static let shared = BinService()
    private let binRetentionHours: TimeInterval = 72 // 72 hours
    private var cleanupTimer: Timer?

    private init() {}

    /// Starts the background cleanup scheduler
    func startCleanupScheduler(repository: PasteRepository) {
        // Run cleanup every hour
        cleanupTimer = Timer.scheduledTimer(withTimeInterval: 3600, repeats: true) { _ in
            Task { @MainActor in
                await self.cleanupBin(repository: repository)
            }
        }
        // Also run immediately on start
        Task {
            await cleanupBin(repository: repository)
        }
    }

    /// Stops the cleanup scheduler
    func stopCleanupScheduler() {
        cleanupTimer?.invalidate()
        cleanupTimer = nil
    }

    /// Moves a paste to the bin by marking it with a deleted timestamp
    func moveToBin(_ paste: Paste, repository: PasteRepository) async throws {
        try await repository.moveToBin(id: paste.id)
    }

    /// Cleans up items in the bin that are older than 72 hours
    func cleanupBin(repository: PasteRepository) async {
        let binItems = try? await repository.fetchBin()
        let cutoffDate = Date().addingTimeInterval(-binRetentionHours)

        for item in binItems ?? [] {
            if let deletedAt = item.metadata.deletedAt, deletedAt < cutoffDate {
                try? await repository.permanentlyDelete(id: item.id)
            }
        }
    }

    /// Returns the bin retention time in hours
    var retentionHours: Int {
        Int(binRetentionHours)
    }
}
