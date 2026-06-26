import SwiftUI

struct CategorySummaryCard: View {
    let category: DocumentCategory
    let count: Int
    let urgentCount: Int
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                HStack(alignment: .top) {
                    Image(systemName: category.systemImage)
                        .font(.title2)
                        .foregroundStyle(isSelected ? .white : AppTheme.ColorToken.primary)
                        .frame(width: 42, height: 42)
                        .background((isSelected ? Color.white : AppTheme.ColorToken.primary).opacity(0.14))
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                    Spacer()

                    Text("\(count)")
                        .font(.headline)
                        .foregroundStyle(isSelected ? .white : AppTheme.ColorToken.primary)
                }

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(category.rawValue)
                        .font(.headline)
                        .foregroundStyle(isSelected ? .white : AppTheme.ColorToken.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Text(summaryText)
                        .font(.caption)
                        .foregroundStyle(isSelected ? .white.opacity(0.82) : AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(AppTheme.Spacing.large)
            .background(isSelected ? AppTheme.ColorToken.primary : AppTheme.ColorToken.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                    .stroke(isSelected ? AppTheme.ColorToken.primary.opacity(0.35) : AppTheme.ColorToken.border, lineWidth: 1)
            )
            .shadow(color: AppTheme.Shadow.cardColor, radius: AppTheme.Shadow.cardRadius, x: 0, y: AppTheme.Shadow.cardY)
        }
        .buttonStyle(.plain)
    }

    private var summaryText: String {
        if urgentCount > 0 {
            return "\(urgentCount) need attention"
        }

        if count == 0 {
            return "No local documents"
        }

        return "All clear"
    }
}
