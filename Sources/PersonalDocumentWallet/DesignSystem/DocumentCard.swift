import SwiftUI

struct DocumentCard: View {
    let title: String
    let category: String
    let expirationText: String
    let remainingText: String
    let status: DocumentStatus

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: "doc.text.fill")
                    .font(.title2)
                    .foregroundStyle(AppTheme.ColorToken.primary)
                    .frame(width: 38, height: 38)
                    .background(AppTheme.ColorToken.primarySoft)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.small, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(category)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .textCase(.uppercase)

                    Text(title)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .lineLimit(2)
                }

                Spacer(minLength: AppTheme.Spacing.small)
            }

            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(expirationText)
                        .font(.subheadline)
                        .foregroundStyle(.primary)

                    Text(remainingText)
                        .font(.footnote)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }

                Spacer()

                StatusBadge(status: status)
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: AppTheme.Shadow.cardRadius, x: 0, y: AppTheme.Shadow.cardY)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    VStack(spacing: 16) {
        DocumentCard(
            title: "Example Passport",
            category: "Passport",
            expirationText: "Expires on Aug 12, 2026",
            remainingText: "47 days remaining",
            status: .expiringSoon
        )
        DocumentCard(
            title: "Vehicle Insurance",
            category: "Insurance",
            expirationText: "Expired on Jun 01, 2026",
            remainingText: "Expired",
            status: .expired
        )
    }
    .padding()
    .background(AppTheme.ColorToken.screenBackground)
}

