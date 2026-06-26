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
                EmptyStateView(
                    systemImage: systemImage,
                    title: emptyTitle,
                    message: emptyMessage
                )
            } else {
                ForEach(documents) { document in
                    Button {
                        onSelect(document)
                    } label: {
                        DocumentCard(
                            title: document.title,
                            category: document.category.rawValue,
                            expirationText: document.expirationText,
                            remainingText: document.remainingText,
                            status: document.status
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var header: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: systemImage)
                .font(.headline)
                .foregroundStyle(tint)
                .frame(width: 36, height: 36)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                HStack(spacing: AppTheme.Spacing.small) {
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(AppTheme.ColorToken.primary)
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
}
