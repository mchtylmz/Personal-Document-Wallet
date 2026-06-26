import SwiftUI

struct ProLockView: View {
    let feature: PlanFeature
    let isLocked: Bool
    var action: (() -> Void)?

    var body: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: isLocked ? "lock.fill" : "checkmark.seal.fill")
                .font(.title3)
                .foregroundStyle(isLocked ? AppTheme.ColorToken.pro : AppTheme.ColorToken.success)
                .frame(width: 28)

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                HStack(spacing: AppTheme.Spacing.small) {
                    Text(feature.title)
                        .font(.headline)
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    if feature.minimumPlan == .pro {
                        PlanBadge(plan: .pro)
                    }
                }

                Text(feature.summary)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: AppTheme.Spacing.small)

            if isLocked {
                Button {
                    action?()
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title3)
                }
                .buttonStyle(.plain)
                .foregroundStyle(AppTheme.ColorToken.pro)
                .accessibilityLabel("Upgrade for \(feature.title)")
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(isLocked ? AppTheme.ColorToken.pro.opacity(0.24) : AppTheme.ColorToken.border, lineWidth: 1)
        )
    }
}

#Preview {
    VStack(spacing: AppTheme.Spacing.medium) {
        ProLockView(feature: .secureNotes, isLocked: true)
        ProLockView(feature: .basicReminders, isLocked: false)
    }
    .padding()
    .background(AppTheme.ColorToken.screenBackground)
}
