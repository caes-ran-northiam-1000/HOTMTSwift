import SwiftUI

struct RootView: View {
    @Environment(AppEnvironment.self) private var environment
    @State private var sidebar = SidebarViewModel()
    @State private var selectedPasteID: UUID?
    @State private var showingBin = false
    @State private var showingPreferences = false

    var body: some View {
        DrawerContainerView(isOpen: $sidebar.isOpen) {
            SidebarView(viewModel: sidebar, selectedPasteID: $selectedPasteID, showingBin: $showingBin)
        } detail: {
            if let id = selectedPasteID {
                PasteEditorView(pasteID: id)
            } else {
                EmptyStateView(message: "Select a paste or create a new one.")
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: .toggleDrawerRequested)) { _ in
            sidebar.isOpen.toggle()
        }
        .onReceive(NotificationCenter.default.publisher(for: .toggleBinRequested)) { _ in
            showingBin.toggle()
        }
        .onReceive(NotificationCenter.default.publisher(for: .togglePinRequested)) { _ in
            if let id = selectedPasteID {
                Task {
                    await environment.pinning.togglePin(id)
                }
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: .moveToBinRequested)) { _ in
            if let id = selectedPasteID {
                Task {
                    try? await environment.repository.moveToBin(id: id)
                    NotificationCenter.default.post(name: .pasteDeleted, object: nil)
                }
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: .newPasteRequested)) { _ in
            Task { @MainActor in
                #if canImport(AppKit)
                let pasteboard = NSPasteboard.general
                let text = pasteboard.string(forType: .string) ?? ""
                guard !text.isEmpty else { return }
                let newPaste = Paste(
                    id: UUID(),
                    title: "Pasted Note",
                    content: PasteContent(attributedText: NSAttributedString(string: text), imageData: nil),
                    metadata: PasteMetadata(createdAt: .now, modifiedAt: .now, isPinned: false, language: nil)
                )
                try? await environment.repository.save(newPaste)
                selectedPasteID = newPaste.id
                NotificationCenter.default.post(name: .pasteCreated, object: nil)
                #endif
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: .showPreferencesRequested)) { _ in
            showingPreferences = true
        }
        .sheet(isPresented: $showingPreferences) {
            PreferencesView()
        }
    }
}
