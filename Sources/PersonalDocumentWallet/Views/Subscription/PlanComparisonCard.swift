import SwiftUI

struct PlanComparisonCard: View {
    let title: String
    let subtitle: String
    let priceText: String
    let systemImage: String
    let isHighlighted: Bool
    let isActive: Bool
    let features: [PlanFeature]

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: systemImage)
                    .font(.title2)
                    .foregroundStyle(isHighlighted ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary)
                    .frame(width: 48, height: 48)
                    .background((isHighlighted ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary).opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    HStack(spacing: AppTheme.Spacing.small) {
                        Text(title)
                            .font(.title3.bold())
                            .foregroundStyle(AppTheme.ColorToken.primary)

                        if isActive {
                            StatusBadge(status: .secure)
                        }
                    }

                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()
            }

            Text(priceText)
                .font(.largeTitle.bold())
                .foregroundStyle(isHighlighted ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary)

            VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                ForEach(features) { feature in
                    PaywallFeatureRow(
                        title: feature.title,
                        summary: feature.summary,
                        systemImage: feature.minimumPlan == .pro ? "sparkles" : "checkmark.circle.fill",
                        isIncluded: isHighlighted || feature.minimumPlan == .free
                    )
                }
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(isHighlighted ? AppTheme.ColorToken.pro.opacity(0.38) : AppTheme.ColorToken.border, lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: AppTheme.Shadow.cardRadius, x: 0, y: AppTheme.Shadow.cardY)
    }
}
