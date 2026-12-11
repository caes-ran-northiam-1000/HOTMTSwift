import Foundation
import SwiftUI

@Observable
@MainActor
final class AppSettings {
    static let shared = AppSettings()

    var theme: AppTheme = .system
    var binRetentionHours: Int = 72
    var defaultSortOrder: SortOrder = .recentlyModified
    var autoDeleteOldBin: Bool = true

    private init() {
        loadSettings()
    }

    private func loadSettings() {
        if let themeRaw = UserDefaults.standard.string(forKey: "theme"),
           let theme = AppTheme(rawValue: themeRaw) {
            self.theme = theme
        }
        self.binRetentionHours = UserDefaults.standard.integer(forKey: "binRetentionHours")
        if self.binRetentionHours == 0 { self.binRetentionHours = 72 }
        if let sortOrderRaw = UserDefaults.standard.string(forKey: "defaultSortOrder"),
           let sortOrder = SortOrder(rawValue: sortOrderRaw) {
            self.defaultSortOrder = sortOrder
        }
        self.autoDeleteOldBin = UserDefaults.standard.bool(forKey: "autoDeleteOldBin")
    }

    func saveSettings() {
        UserDefaults.standard.set(theme.rawValue, forKey: "theme")
        UserDefaults.standard.set(binRetentionHours, forKey: "binRetentionHours")
        UserDefaults.standard.set(defaultSortOrder.rawValue, forKey: "defaultSortOrder")
        UserDefaults.standard.set(autoDeleteOldBin, forKey: "autoDeleteOldBin")
    }
}

enum AppTheme: String, CaseIterable, Identifiable {
    case light
    case dark
    case system

    var id: Self { self }

    var displayName: String {
        switch self {
        case .light: "Light"
        case .dark: "Dark"
        case .system: "System"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .light: .light
        case .dark: .dark
        case .system: nil
        }
    }
}
