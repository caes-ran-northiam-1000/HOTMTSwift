import Foundation
import Observation

@Observable
@MainActor
final class SidebarViewModel {
    var isOpen: Bool = true
    var isShowingExportSheet = false

    func toggle() {
        isOpen.toggle()
    }

    func requestShare() {
        isShowingExportSheet = true
    }
}
