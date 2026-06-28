import SwiftUI

struct PaywallFeatureRow: View {
    let title: String
    let summary: String
    let systemImage: String
    let isIncluded: Bool

    var body: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: isIncluded ? systemImage : "minus.circle")
                .font(.subheadline.weight(.bold))
                .foregroundStyle(isIncluded ? AppTheme.ColorToken.success : AppTheme.ColorToken.secondaryText)
                .frame(width: 36, height: 36)
                .background((isIncluded ? AppTheme.ColorToken.success : AppTheme.ColorToken.secondaryText).opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(AppTheme.ColorToken.primary)
                    .fixedSize(horizontal: false, vertical: true)

                Text(summary)
                    .font(.caption)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer()
        }
        .padding(AppTheme.Spacing.medium)
        .background(Color(uiColor: .systemBackground).opacity(0.62))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
    }
}
