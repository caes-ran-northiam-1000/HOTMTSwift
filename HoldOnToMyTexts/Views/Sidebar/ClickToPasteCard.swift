import SwiftUI
#if canImport(AppKit)
import AppKit
#endif

struct ClickToPasteCard: View {
    @Binding var selectedPasteID: UUID?
    let repository: PasteRepository
    let onPasteCreated: () -> Void
    @State private var isPulsing = false

    var body: some View {
        Button(action: createPasteFromClipboard) {
            VStack(spacing: 6) {
                Image(systemName: "doc.on.clipboard.fill")
                    .font(.system(size: 20))
                    .foregroundStyle(.blue)
                    .scaleEffect(isPulsing ? 1.1 : 1.0)
                    .animation(.easeInOut(duration: 0.6).repeatForever(autoreverses: true), value: isPulsing)

                Text("Click to Paste")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)

                Text("Creates a new note")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: 140)
            .padding(.vertical, 12)
            .padding(.horizontal, 8)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(.blue.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(.blue.opacity(0.3), lineWidth: 1.5)
                    )
            )
        }
        .buttonStyle(.plain)
        .onAppear {
            isPulsing = true
        }
    }

    private func createPasteFromClipboard() {
        #if canImport(AppKit)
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

        Task { @MainActor in
            let newPaste = Paste(
                id: UUID(),
                title: imageData != nil ? "Image" : "Pasted Note",
                content: PasteContent(attributedText: NSAttributedString(string: text), imageData: imageData),
                metadata: PasteMetadata(
                    createdAt: .now,
                    modifiedAt: .now,
                    isPinned: false,
                    language: language
                )
            )
            try? await repository.save(newPaste)
            selectedPasteID = newPaste.id
            onPasteCreated()
        }
        #elseif canImport(UIKit)
        let text = UIPasteboard.general.string ?? ""
        let imageData = UIPasteboard.general.image?.pngData()
        guard !text.isEmpty || imageData != nil else { return }

        Task { @MainActor in
            let newPaste = Paste(
                id: UUID(),
                title: imageData != nil ? "Image" : "Pasted Note",
                content: PasteContent(attributedText: NSAttributedString(string: text), imageData: imageData),
                metadata: PasteMetadata(
                    createdAt: .now,
                    modifiedAt: .now,
                    isPinned: false,
                    language: imageData != nil ? .image : nil
                )
            )
            try? await repository.save(newPaste)
            selectedPasteID = newPaste.id
            onPasteCreated()
        }
        #endif
    }
}

