import SwiftUI

struct MockUpgradeButton: View {
    let isPro: Bool
    let upgradeAction: () -> Void
    let downgradeAction: () -> Void

    var body: some View {
        Button {
            if isPro {
                downgradeAction()
            } else {
                upgradeAction()
            }
        } label: {
            Label(isPro ? "Switch to Free mock" : "Mock Upgrade to Pro for $1", systemImage: isPro ? "arrow.down.circle" : "arrow.up.circle.fill")
                .frame(maxWidth: .infinity)
        }
        .mockUpgradeButtonStyle(isSecondary: isPro)
        .accessibilityLabel(isPro ? "Switch to Free mock" : "Mock Upgrade to Pro for one dollar")
    }
}

private extension View {
    @ViewBuilder
    func mockUpgradeButtonStyle(isSecondary: Bool) -> some View {
        if isSecondary {
            buttonStyle(.secondaryApp)
        } else {
            buttonStyle(.primaryApp)
        }
    }
}
