import Foundation
import AppKit
import Observation

@Observable
@MainActor
final class PasteEditorViewModel {
    private(set) var paste: Paste
    private(set) var isSaving = false
    var isRichModeEnabled = true

    private let repository: PasteRepository
    private let highlighter: SyntaxHighlighter
    private var saveTask: Task<Void, Never>?
    private var undoStack: [NSAttributedString] = []
    private var redoStack: [NSAttributedString] = []

    init(paste: Paste, repository: PasteRepository, highlighter: SyntaxHighlighter) {
        self.paste = paste
        self.repository = repository
        self.highlighter = highlighter
    }

    func updateContent(_ attributed: NSAttributedString) {
        saveToUndoStack()
        paste.content.attributedText = attributed
        paste.metadata.modifiedAt = .now
        scheduleSave()
    }

    func rename(to title: String) {
        paste.title = title
        paste.metadata.modifiedAt = .now
        scheduleSave()
    }

    func rehighlight() {
        let highlighted = highlighter.highlight(paste.content.attributedText,
                                                language: paste.metadata.language)
        paste.content.attributedText = highlighted
    }

    func toggleBold() {
        guard isRichModeEnabled else { return }
        let current = paste.content.attributedText
        let mutable = NSMutableAttributedString(attributedString: current)
        
        // Apply bold to entire content for simplicity
        let currentFont = mutable.attribute(.font, at: 0, effectiveRange: nil) as? NSFont ?? NSFont.systemFont(ofSize: 14)
        let newFont: NSFont
        if currentFont.fontDescriptor.symbolicTraits.contains(.bold) {
            let descriptor = currentFont.fontDescriptor.withSymbolicTraits([])
            newFont = NSFont(descriptor: descriptor, size: currentFont.pointSize) ?? currentFont
        } else {
            let descriptor = currentFont.fontDescriptor.withSymbolicTraits([.bold])
            newFont = NSFont(descriptor: descriptor, size: currentFont.pointSize) ?? currentFont
        }
        mutable.addAttribute(.font, value: newFont, range: NSRange(location: 0, length: mutable.length))
        paste.content.attributedText = mutable
        scheduleSave()
    }

    func toggleItalic() {
        guard isRichModeEnabled else { return }
        let current = paste.content.attributedText
        let mutable = NSMutableAttributedString(attributedString: current)
        
        let currentFont = mutable.attribute(.font, at: 0, effectiveRange: nil) as? NSFont ?? NSFont.systemFont(ofSize: 14)
        let newFont: NSFont
        if currentFont.fontDescriptor.symbolicTraits.contains(.italic) {
            let descriptor = currentFont.fontDescriptor.withSymbolicTraits([])
            newFont = NSFont(descriptor: descriptor, size: currentFont.pointSize) ?? currentFont
        } else {
            let descriptor = currentFont.fontDescriptor.withSymbolicTraits([.italic])
            newFont = NSFont(descriptor: descriptor, size: currentFont.pointSize) ?? currentFont
        }
        mutable.addAttribute(.font, value: newFont, range: NSRange(location: 0, length: mutable.length))
        paste.content.attributedText = mutable
        scheduleSave()
    }

    func toggleCode() {
        guard isRichModeEnabled else { return }
        let current = paste.content.attributedText
        let mutable = NSMutableAttributedString(attributedString: current)
        
        let currentFont = mutable.attribute(.font, at: 0, effectiveRange: nil) as? NSFont ?? NSFont.systemFont(ofSize: 14)
        let newFont = NSFont.monospacedSystemFont(ofSize: currentFont.pointSize, weight: .regular)
        mutable.addAttribute(.font, value: newFont, range: NSRange(location: 0, length: mutable.length))
        paste.content.attributedText = mutable
        scheduleSave()
    }

    func clear() {
        saveToUndoStack()
        paste.content.attributedText = NSAttributedString(string: "")
        scheduleSave()
    }

    func undo() {
        guard !undoStack.isEmpty else { return }
        redoStack.append(paste.content.attributedText)
        paste.content.attributedText = undoStack.removeLast()
        scheduleSave()
    }

    func redo() {
        guard !redoStack.isEmpty else { return }
        undoStack.append(paste.content.attributedText)
        paste.content.attributedText = redoStack.removeLast()
        scheduleSave()
    }

    private func saveToUndoStack() {
        undoStack.append(paste.content.attributedText)
        if undoStack.count > 50 {
            undoStack.removeFirst()
        }
        redoStack.removeAll()
    }

    /// Debounces writes so typing does not hit the store on every keystroke.
    private func scheduleSave() {
        saveTask?.cancel()
        saveTask = Task {
            try? await Task.sleep(for: .milliseconds(600))
            guard !Task.isCancelled else { return }
            await save()
        }
    }

    private func save() async {
        isSaving = true
        defer { isSaving = false }
        try? await repository.save(paste)
    }
}
