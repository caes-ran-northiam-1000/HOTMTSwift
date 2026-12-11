import SwiftUI

#if canImport(AppKit)
import AppKit
#endif

struct AppCommands: Commands {
    let environment: AppEnvironment
    let settings: AppSettings

    var body: some Commands {
        CommandGroup(replacing: .newItem) {
            Button("New Paste") {
                NotificationCenter.default.post(name: .newPasteRequested, object: nil)
            }
            .keyboardShortcut("n", modifiers: .command)
        }

        CommandGroup(replacing: .appInfo) {
            Button("Preferences...") {
                NotificationCenter.default.post(name: .showPreferencesRequested, object: nil)
            }
            .keyboardShortcut(",", modifiers: .command)
        }

        CommandMenu("Paste") {
            Button("Toggle Drawer") {
                NotificationCenter.default.post(name: .toggleDrawerRequested, object: nil)
            }
            .keyboardShortcut("d", modifiers: .command)

            Button("Pin/Unpin Current Paste") {
                NotificationCenter.default.post(name: .togglePinRequested, object: nil)
            }
            .keyboardShortcut("p", modifiers: [.command, .shift])

            Divider()

            Button("Move to Bin") {
                NotificationCenter.default.post(name: .moveToBinRequested, object: nil)
            }
            .keyboardShortcut("b", modifiers: [.command, .shift])

            Button("Toggle Bin View") {
                NotificationCenter.default.post(name: .toggleBinRequested, object: nil)
            }
            .keyboardShortcut("b", modifiers: .command)
        }

        #if canImport(AppKit)
        // Standard Edit menu for Cut/Copy/Paste (macOS only)
        CommandMenu("Edit") {
            Button("Cut") {
                NSApp.sendAction(#selector(NSText.cut(_:)), to: nil, from: nil)
            }
            .keyboardShortcut("x", modifiers: .command)

            Button("Copy") {
                NSApp.sendAction(#selector(NSText.copy(_:)), to: nil, from: nil)
            }
            .keyboardShortcut("c", modifiers: .command)

            Button("Paste") {
                NSApp.sendAction(#selector(NSText.paste(_:)), to: nil, from: nil)
            }
            .keyboardShortcut("v", modifiers: .command)

            Divider()

            Button("Select All") {
                NSApp.sendAction(#selector(NSText.selectAll(_:)), to: nil, from: nil)
            }
            .keyboardShortcut("a", modifiers: .command)

            Divider()

            Button("Undo") {
                NSApp.sendAction(Selector(("undo:")), to: nil, from: nil)
            }
            .keyboardShortcut("z", modifiers: .command)

            Button("Redo") {
                NSApp.sendAction(Selector(("redo:")), to: nil, from: nil)
            }
            .keyboardShortcut("z", modifiers: [.command, .shift])
        }
        #endif
    }
}

extension Notification.Name {
    static let newPasteRequested = Notification.Name("newPasteRequested")
    static let toggleDrawerRequested = Notification.Name("toggleDrawerRequested")
    static let togglePinRequested = Notification.Name("togglePinRequested")
    static let moveToBinRequested = Notification.Name("moveToBinRequested")
    static let toggleBinRequested = Notification.Name("toggleBinRequested")
    static let showPreferencesRequested = Notification.Name("showPreferencesRequested")
    static let pasteCreated = Notification.Name("pasteCreated")
    static let pasteDeleted = Notification.Name("pasteDeleted")
}
