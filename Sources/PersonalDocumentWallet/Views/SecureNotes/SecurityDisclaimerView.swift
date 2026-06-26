import SwiftUI

struct SecurityDisclaimerView: View {
    var body: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: "exclamationmark.shield.fill")
                .font(.title3)
                .foregroundStyle(AppTheme.ColorToken.warning)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text("Security placeholder")
                    .font(.headline)
                    .foregroundStyle(AppTheme.ColorToken.primary)

                Text("PIN, biometric lock, encrypted local storage, and backend sync are planned but not active in this phase. Avoid storing real sensitive secrets in demo data.")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer()
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.warning.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.warning.opacity(0.28), lineWidth: 1)
        )
    }
}
