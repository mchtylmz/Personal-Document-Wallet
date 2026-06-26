import SwiftUI

struct EmptyStateView: View {
    let systemImage: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: AppTheme.Spacing.medium) {
            Image(systemName: systemImage)
                .font(.system(size: 42, weight: .semibold))
                .foregroundStyle(AppTheme.ColorToken.primary)
                .frame(width: 72, height: 72)
                .background(AppTheme.ColorToken.primarySoft)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))

            VStack(spacing: AppTheme.Spacing.small) {
                Text(title)
                    .font(.headline)
                    .multilineTextAlignment(.center)

                Text(message)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(AppTheme.Spacing.xLarge)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        )
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    EmptyStateView(
        systemImage: "doc.badge.plus",
        title: "No documents yet",
        message: "Add your first document to start tracking dates and reminders."
    )
    .padding()
    .background(AppTheme.ColorToken.screenBackground)
}

