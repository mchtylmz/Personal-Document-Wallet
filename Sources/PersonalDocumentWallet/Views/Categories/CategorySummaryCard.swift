import SwiftUI

struct CategorySummaryCard: View {
    let category: DocumentCategory
    let count: Int
    let urgentCount: Int
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            CategoryCardShell(
                title: category.rawValue,
                count: count,
                systemImage: category.systemImage,
                tint: urgentCount > 0 ? AppTheme.ColorToken.warning : AppTheme.ColorToken.primary,
                isSelected: isSelected,
                badgeText: summaryText
            )
        }
        .buttonStyle(.plain)
    }

    private var summaryText: String {
        if urgentCount > 0 {
            return "\(urgentCount) urgent"
        }

        if count == 0 {
            return "Empty"
        }

        return "Ready"
    }
}

struct CategoryCardShell: View {
    let title: String
    let count: Int
    let systemImage: String
    let tint: Color
    let isSelected: Bool
    let badgeText: String

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(spacing: AppTheme.Spacing.small) {
                Image(systemName: systemImage)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(tint)
                    .frame(width: 38, height: 38)
                    .background(tint.opacity(isSelected ? 0.18 : 0.12))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                Spacer(minLength: 0)

                Text("\(count)")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(isSelected ? .white : tint)
                    .frame(minWidth: 26)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 5)
                    .background(isSelected ? tint : tint.opacity(0.12))
                    .clipShape(Capsule())
            }

            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.82)

                HStack(spacing: AppTheme.Spacing.xSmall) {
                    Circle()
                        .fill(tint)
                        .frame(width: 6, height: 6)

                    Text(badgeText)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .lineLimit(1)
                        .minimumScaleFactor(0.82)
                }
            }
        }
        .frame(minHeight: 86, alignment: .topLeading)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppTheme.Spacing.medium)
        .background(cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(isSelected ? tint.opacity(0.48) : AppTheme.ColorToken.border, lineWidth: isSelected ? 1.5 : 1)
        )
        .overlay(alignment: .topTrailing) {
            if isSelected {
                Image(systemName: "checkmark.circle.fill")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)
                    .padding(8)
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .scaleEffect(isSelected ? 1.015 : 1)
        .shadow(color: AppTheme.Shadow.cardColor, radius: isSelected ? 12 : 7, x: 0, y: isSelected ? 7 : 4)
        .animation(.snappy(duration: 0.22), value: isSelected)
    }

    private var cardBackground: some ShapeStyle {
        if isSelected {
            return AnyShapeStyle(
                LinearGradient(
                    colors: [
                        tint.opacity(0.14),
                        AppTheme.ColorToken.cardBackground
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
        }

        return AnyShapeStyle(AppTheme.ColorToken.cardBackground)
    }
}
