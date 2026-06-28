import SwiftUI

struct SecureNoteCard: View {
    let document: WalletDocument
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                    Image(systemName: document.category.systemImage)
                        .font(.headline.weight(.bold))
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .frame(width: 44, height: 44)
                        .background(AppTheme.ColorToken.primarySoft)
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                    VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                        Text(document.title)
                            .font(.headline)
                            .foregroundStyle(.primary)
                            .fixedSize(horizontal: false, vertical: true)

                        HStack(spacing: AppTheme.Spacing.small) {
                            Text(document.category.rawValue)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                                .textCase(.uppercase)

                            Text(document.remainingText)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(document.status.color)
                                .lineLimit(1)
                        }
                    }

                    Spacer()

                    StatusBadge(status: .secure)
                }

                Text(document.secureNote)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)

                HStack {
                    Label("Tap to review document", systemImage: "arrow.up.right")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Spacer()
                }
            }
            .padding(AppTheme.Spacing.large)
            .background(
                LinearGradient(
                    colors: [
                        AppTheme.ColorToken.cardBackground,
                        AppTheme.ColorToken.success.opacity(0.06)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .stroke(AppTheme.ColorToken.success.opacity(0.24), lineWidth: 1)
            )
            .shadow(color: AppTheme.Shadow.cardColor, radius: 12, x: 0, y: 7)
        }
        .buttonStyle(.plain)
    }
}
