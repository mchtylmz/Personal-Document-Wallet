import SwiftUI

struct DocumentDetailSection: View {
    let title: String
    let systemImage: String
    let content: String
    var badgeText: String?
    var isLocked: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(spacing: AppTheme.Spacing.small) {
                Image(systemName: systemImage)
                    .foregroundStyle(isLocked ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary)

                Text(title)
                    .font(.headline)
                    .foregroundStyle(AppTheme.ColorToken.primary)

                Spacer()

                if let badgeText {
                    Text(badgeText)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(isLocked ? AppTheme.ColorToken.pro : AppTheme.ColorToken.secondaryText)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background((isLocked ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary).opacity(0.1))
                        .clipShape(Capsule())
                }
            }

            Text(content)
                .font(.body)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        )
    }
}
