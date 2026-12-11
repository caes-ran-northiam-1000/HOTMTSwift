import SwiftUI

struct PasteEditorView: View {
    @Environment(AppEnvironment.self) private var environment
    let pasteID: UUID
    @State private var viewModel: PasteEditorViewModel?
    @State private var charCount = 0
    @State private var wordCount = 0

    var body: some View {
        VStack(spacing: 0) {
            if let viewModel {
                // Active Card Header
                ActiveCardHeader(paste: viewModel.paste)

                Divider()

                // Image Preview Area (if applicable)
                if let language = viewModel.paste.metadata.language, language == .image {
                    ImagePreviewCard(imageData: viewModel.paste.content.imageData)
                        .frame(height: 200)
                    Divider()
                }

                // Text Editor with Toolbar
                VStack(spacing: 0) {
                    EditorToolbar(viewModel: viewModel)
                    RichTextEditorView(
                        text: Binding(
                            get: { viewModel.paste.content.attributedText },
                            set: {
                                viewModel.updateContent($0)
                                updateCounts($0)
                            }
                        )
                    )
                    .onAppear {
                        updateCounts(viewModel.paste.content.attributedText)
                    }
                }

                // Status Bar
                StatusBar(charCount: charCount, wordCount: wordCount, isSaving: viewModel.isSaving)
            } else {
                ProgressView()
            }
        }
        .task(id: pasteID) {
            guard let paste = try? await environment.repository.fetch(id: pasteID) else { return }
            viewModel = PasteEditorViewModel(
                paste: paste,
                repository: environment.repository,
                highlighter: SyntaxHighlighter()
            )
            updateCounts(paste.content.attributedText)
        }
    }

    private func updateCounts(_ attributed: NSAttributedString) {
        let text = attributed.string
        charCount = text.count
        wordCount = text.split { $0.isWhitespace || $0.isNewline }.count
    }
}

struct ActiveCardHeader: View {
    let paste: Paste

    var body: some View {
        HStack {
            // ID and type
            HStack(spacing: 8) {
                Text("#\(String(paste.id.uuidString.prefix(4)))")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text("•")
                    .foregroundStyle(.secondary)

                Text(formatTime(paste.metadata.modifiedAt))
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text("•")
                    .foregroundStyle(.secondary)

                if let language = paste.metadata.language {
                    Text(language.displayName)
                        .font(.caption)
                        .foregroundStyle(.blue)
                } else {
                    Text("Text")
                        .font(.caption)
                        .foregroundStyle(.green)
                }
            }

            Spacer()

            // Copy button
            Button(action: {}) {
                Image(systemName: "doc.on.doc")
                    .font(.caption)
            }
            .buttonStyle(.bordered)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(.ultraThinMaterial)
    }

    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

struct ImagePreviewCard: View {
    let imageData: Data?

    var body: some View {
        VStack {
            HStack {
                Text("-- PASTED / ATTACHED IMAGE VIEW --")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                Spacer()
            }
            .padding(.horizontal)
            .padding(.top, 8)

            if let imageData = imageData, let nsImage = NSImage(data: imageData) {
                Image(nsImage: nsImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxHeight: 180)
                    .cornerRadius(8)
                    .padding()
            } else {
                Rectangle()
                    .fill(.quaternary)
                    .overlay {
                        VStack(spacing: 8) {
                            Image(systemName: "photo")
                                .font(.largeTitle)
                                .foregroundStyle(.secondary)
                            Text("Pasted Image Preview")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text("1280 × 720  •  PNG  •  [Fit] [100%]")
                                .font(.caption2)
                                .foregroundStyle(.tertiary)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
            }
        }
    }
}

struct StatusBar: View {
    let charCount: Int
    let wordCount: Int
    let isSaving: Bool

    var body: some View {
        HStack {
            Text("Status: Ready")
                .font(.caption2)
                .foregroundStyle(.secondary)

            Spacer()

            HStack(spacing: 16) {
                Text("Chars: \(charCount)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)

                Text("Words: \(wordCount)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)

                if isSaving {
                    HStack(spacing: 4) {
                        ProgressView()
                            .controlSize(.small)
                        Text("Saving...")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                } else {
                    Text("Saved ✓")
                        .font(.caption2)
                        .foregroundStyle(.green)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(.ultraThinMaterial)
    }
}
