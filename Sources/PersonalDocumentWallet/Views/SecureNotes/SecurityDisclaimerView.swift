import SwiftUI

struct SecurityDisclaimerView: View {
    var body: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: "exclamationmark.shield.fill")
                .font(.headline.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.warning)
                .frame(width: 42, height: 42)
                .background(AppTheme.ColorToken.warning.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text("Security preview")
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text("PIN, biometric lock, encrypted local storage, and backend sync are planned but not active in this phase. Avoid storing real sensitive secrets in demo data.")
                    .font(.caption)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer()
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.warning.opacity(0.2), lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 7, y: 4)
    }
}
