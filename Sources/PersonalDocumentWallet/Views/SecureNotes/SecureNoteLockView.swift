import SwiftUI

struct SecureNoteLockView: View {
    let upgradeAction: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: "lock.fill")
                    .font(.title2)
                    .foregroundStyle(AppTheme.ColorToken.pro)
                    .frame(width: 48, height: 48)
                    .background(AppTheme.ColorToken.pro.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    HStack(spacing: AppTheme.Spacing.small) {
                        Text("Secure notes are locked")
                            .font(.title3.bold())
                            .foregroundStyle(AppTheme.ColorToken.primary)

                        PlanBadge(plan: .pro)
                    }

                    Text("This mock phase treats secure notes as a Pro candidate. Upgrade is local-only and does not start payment.")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            Button {
                upgradeAction()
            } label: {
                Label("Mock Upgrade to Pro", systemImage: "arrow.up.circle.fill")
            }
            .buttonStyle(.primaryApp)
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.pro.opacity(0.26), lineWidth: 1)
        )
    }
}
