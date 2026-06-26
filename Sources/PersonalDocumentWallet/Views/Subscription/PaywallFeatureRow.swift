import SwiftUI

struct PaywallFeatureRow: View {
    let title: String
    let summary: String
    let systemImage: String
    let isIncluded: Bool

    var body: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: isIncluded ? systemImage : "minus.circle")
                .font(.headline)
                .foregroundStyle(isIncluded ? AppTheme.ColorToken.success : AppTheme.ColorToken.secondaryText)
                .frame(width: 28)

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
    }
}
