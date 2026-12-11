import SwiftUI

@main
struct HoldOnToMyTextsApp: App {
    @State private var environment = AppEnvironment()
    @State private var settings = AppSettings.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(environment)
                .preferredColorScheme(settings.theme.colorScheme)
                .onAppear {
                    // Start bin cleanup scheduler
                    BinService.shared.startCleanupScheduler(repository: environment.repository)
                    // Setup menu bar icon
                    MenuBarIcon.shared.setup(repository: environment.repository)
                }
                .onDisappear {
                    BinService.shared.stopCleanupScheduler()
                }
        }
        .commands {
            AppCommands(environment: environment, settings: settings)
        }
    }
}
