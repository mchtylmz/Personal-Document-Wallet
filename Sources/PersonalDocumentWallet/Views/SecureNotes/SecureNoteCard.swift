import SwiftUI

struct SecureNoteCard: View {
    let document: WalletDocument
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                    Image(systemName: "lock.shield.fill")
                        .font(.title3)
                        .foregroundStyle(AppTheme.ColorToken.success)
                        .frame(width: 42, height: 42)
                        .background(AppTheme.ColorToken.success.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                    VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                        Text(document.title)
                            .font(.headline)
                            .foregroundStyle(AppTheme.ColorToken.primary)
                            .fixedSize(horizontal: false, vertical: true)

                        Text(document.category.rawValue)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(AppTheme.ColorToken.secondaryText)
                            .textCase(.uppercase)
                    }

                    Spacer()

                    StatusBadge(status: .secure)
                }

                Text(document.secureNote)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(AppTheme.Spacing.large)
            .background(AppTheme.ColorToken.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                    .stroke(AppTheme.ColorToken.success.opacity(0.24), lineWidth: 1)
            )
            .shadow(color: AppTheme.Shadow.cardColor, radius: AppTheme.Shadow.cardRadius, x: 0, y: AppTheme.Shadow.cardY)
        }
        .buttonStyle(.plain)
    }
}
