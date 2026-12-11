import Foundation
import AppKit
import SwiftUI

@MainActor
final class MenuBarIcon {
    static let shared = MenuBarIcon()
    private var statusItem: NSStatusItem?
    private var repository: PasteRepository?

    private init() {}

    func setup(repository: PasteRepository) {
        self.repository = repository

        // Create status item
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)

        if let button = statusItem?.button {
            button.image = NSImage(systemSymbolName: "doc.on.clipboard", accessibilityDescription: "Paste")
            button.image?.isTemplate = true
        }

        // Build menu
        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Quick Paste", action: #selector(quickPaste), keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Open Hold On to My Texts", action: #selector(openApp), keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit", action: #selector(quitApp), keyEquivalent: "q"))

        statusItem?.menu = menu
    }

    @objc private func quickPaste() {
        guard let repository = repository else { return }

        let pasteboard = NSPasteboard.general
        var text = pasteboard.string(forType: .string) ?? ""
        var imageData: Data?
        var language: SyntaxLanguage? = nil

        // Check for image
        if let image = pasteboard.data(forType: .tiff) ?? pasteboard.data(forType: .png) {
            imageData = image
            language = .image
            if text.isEmpty {
                text = "Image"
            }
        }

        guard !text.isEmpty || imageData != nil else { return }

        Task {
            let newPaste = Paste(
                id: UUID(),
                title: imageData != nil ? "Image" : "Quick Paste",
                content: PasteContent(attributedText: NSAttributedString(string: text), imageData: imageData),
                metadata: PasteMetadata(
                    createdAt: .now,
                    modifiedAt: .now,
                    isPinned: false,
                    language: language
                )
            )
            try? await repository.save(newPaste)
            NotificationCenter.default.post(name: .pasteCreated, object: nil)

            // Bring app to front
            NSApp.activate(ignoringOtherApps: true)
        }
    }

    @objc private func openApp() {
        NSApp.activate(ignoringOtherApps: true)
    }

    @objc private func quitApp() {
        NSApplication.shared.terminate(nil)
    }
}
