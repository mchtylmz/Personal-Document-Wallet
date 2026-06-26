import SwiftUI

struct SettingsInfoRow: View {
    let title: String
    let summary: String
    let systemImage: String
    let tint: Color
    var badgeText: String?

    var body: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: systemImage)
                .font(.headline)
                .foregroundStyle(tint)
                .frame(width: 32, height: 32)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.small, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                HStack(spacing: AppTheme.Spacing.small) {
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    if let badgeText {
                        Text(badgeText)
                            .font(.caption.weight(.bold))
                            .foregroundStyle(AppTheme.ColorToken.pro)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(AppTheme.ColorToken.pro.opacity(0.12))
                            .clipShape(Capsule())
                    }
                }

                Text(summary)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.vertical, AppTheme.Spacing.xSmall)
    }
}
