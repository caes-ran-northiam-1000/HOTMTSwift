import SwiftUI

struct ExportFormatPicker: View {
    @Binding var selection: ExportFormat

    var body: some View {
        Picker("Format", selection: $selection) {
            Text("Plain Text").tag(ExportFormat.plainText)
            Text("Rich Text (RTF)").tag(ExportFormat.rtf)
            Text("Markdown").tag(ExportFormat.markdown)
        }
        .pickerStyle(.segmented)
    }
}
