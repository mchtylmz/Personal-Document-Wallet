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
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(isLocked ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary)
                    .frame(width: 34, height: 34)
                    .background((isLocked ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary).opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                Text(title)
                    .font(.headline.bold())
                    .foregroundStyle(.primary)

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
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 7, y: 4)
    }
}
