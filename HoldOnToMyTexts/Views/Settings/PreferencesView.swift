import SwiftUI

struct PreferencesView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var settings = AppSettings.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Preferences")
                .font(.headline)

            Divider()

            // Theme
            VStack(alignment: .leading, spacing: 8) {
                Text("Appearance")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Picker("Theme", selection: $settings.theme) {
                    ForEach(AppTheme.allCases) { theme in
                        Text(theme.displayName).tag(theme)
                    }
                }
                .pickerStyle(.segmented)
            }

            // Bin Settings
            VStack(alignment: .leading, spacing: 8) {
                Text("Bin Settings")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack {
                    Text("Auto-delete after")
                    Picker("Hours", selection: $settings.binRetentionHours) {
                        Text("24 hours").tag(24)
                        Text("48 hours").tag(48)
                        Text("72 hours").tag(72)
                        Text("7 days").tag(168)
                        Text("30 days").tag(720)
                    }
                    .pickerStyle(.menu)
                }

                Toggle("Enable auto-cleanup", isOn: $settings.autoDeleteOldBin)
            }

            // Default Sort
            VStack(alignment: .leading, spacing: 8) {
                Text("Default Sort Order")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Picker("Sort", selection: $settings.defaultSortOrder) {
                    ForEach(SortOrder.allCases) { order in
                        Text(order.displayName).tag(order)
                    }
                }
                .pickerStyle(.menu)
            }

            Divider()

            HStack {
                Spacer()
                Button("Close") {
                    settings.saveSettings()
                    dismiss()
                }
                .keyboardShortcut(.defaultAction)
            }
        }
        .padding()
        .frame(width: 400)
    }
}
