import SwiftUI

struct PlanComparisonCard: View {
    let title: String
    let subtitle: String
    let priceText: String
    var priceSubtext: String? = nil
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

            if isHighlighted {
                Label("Best value for personal document security", systemImage: "sparkles")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.pro)
                    .padding(.horizontal, AppTheme.Spacing.medium)
                    .padding(.vertical, AppTheme.Spacing.small)
                    .background(AppTheme.ColorToken.pro.opacity(0.12))
                    .clipShape(Capsule())
            }

            HStack(alignment: .firstTextBaseline, spacing: AppTheme.Spacing.small) {
                Text(priceText)
                    .font(.largeTitle.bold())
                    .foregroundStyle(isHighlighted ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary)

                if let priceSubtext {
                    Text(priceSubtext)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }
            }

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
        .background(
            isHighlighted
                ? AnyShapeStyle(
                    LinearGradient(
                        colors: [
                            AppTheme.ColorToken.cardBackground,
                            AppTheme.ColorToken.pro.opacity(0.08)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                : AnyShapeStyle(AppTheme.ColorToken.cardBackground)
        )
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(isHighlighted ? AppTheme.ColorToken.pro.opacity(0.42) : AppTheme.ColorToken.border, lineWidth: isHighlighted ? 1.5 : 1)
        )
        .shadow(color: isHighlighted ? AppTheme.ColorToken.pro.opacity(0.12) : AppTheme.Shadow.cardColor, radius: isHighlighted ? 18 : AppTheme.Shadow.cardRadius, x: 0, y: isHighlighted ? 10 : AppTheme.Shadow.cardY)
    }
}
