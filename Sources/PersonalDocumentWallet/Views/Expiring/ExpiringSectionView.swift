import SwiftUI

struct ExpiringSectionView: View {
    let title: String
    let subtitle: String
    let systemImage: String
    let tint: Color
    let documents: [WalletDocument]
    let emptyTitle: String
    let emptyMessage: String
    let onSelect: (WalletDocument) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            header

            if documents.isEmpty {
                compactEmptyState
            } else {
                VStack(spacing: AppTheme.Spacing.medium) {
                    ForEach(documents) { document in
                        Button {
                            onSelect(document)
                        } label: {
                            ExpiringDocumentRow(document: document, tint: tint)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(tint.opacity(0.16), lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 10, y: 6)
    }

    private var header: some View {
        HStack(alignment: .center, spacing: AppTheme.Spacing.medium) {
            Image(systemName: systemImage)
                .font(.headline.weight(.bold))
                .foregroundStyle(tint)
                .frame(width: 42, height: 42)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                HStack(spacing: AppTheme.Spacing.small) {
                    Text(title)
                        .font(.title3.bold())
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("\(documents.count)")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(tint)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(tint.opacity(0.12))
                        .clipShape(Capsule())
                }

                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer()
        }
    }

    private var compactEmptyState: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: "checkmark.circle.fill")
                .font(.headline.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.success)
                .frame(width: 34, height: 34)
                .background(AppTheme.ColorToken.success.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text(emptyTitle)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(.primary)

                Text(emptyMessage)
                    .font(.caption)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(AppTheme.Spacing.medium)
        .background(AppTheme.ColorToken.screenBackground.opacity(0.72))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
    }
}

private struct ExpiringDocumentRow: View {
    let document: WalletDocument
    let tint: Color

    var body: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            Image(systemName: document.category.systemImage)
                .font(.headline.weight(.bold))
                .foregroundStyle(document.status.color)
                .frame(width: 42, height: 42)
                .background(document.status.color.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text(document.title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .lineLimit(1)

                Text("\(document.category.rawValue) • \(document.remainingText)")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.78)
            }

            Spacer(minLength: AppTheme.Spacing.small)

            Image(systemName: "chevron.right")
                .font(.footnote.weight(.bold))
                .foregroundStyle(tint)
        }
        .padding(AppTheme.Spacing.medium)
        .background(AppTheme.ColorToken.screenBackground.opacity(0.72))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(tint.opacity(0.12), lineWidth: 1)
        )
    }
}
