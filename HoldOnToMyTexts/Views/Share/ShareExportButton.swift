import SwiftUI

struct ShareExportButton: View {
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            Image(systemName: "square.and.arrow.up")
        }
        .help("Share or export")
    }
}
