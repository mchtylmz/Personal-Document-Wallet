import Foundation

struct SecuritySettingsViewModel {
    let isPro: Bool

    var lockSummary: String {
        isPro ? "PIN and biometric controls are unlocked as mock Pro placeholders." : "PIN and biometric controls are Pro candidate placeholders."
    }

    var localDataSummary: String {
        "Document records are local-first in this phase. Real secure file storage and encrypted sync are future decisions."
    }
}
