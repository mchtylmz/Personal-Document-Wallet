import SwiftData
import SwiftUI

struct ExpiringSoonPlaceholderView: View {
    @Query(sort: \WalletDocument.expirationDate) private var documents: [WalletDocument]

    private var flaggedDocuments: [WalletDocument] {
        documents.filter { $0.status == .expiringSoon || $0.status == .expired }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                    Text("Expiring soon")
                        .font(.largeTitle.bold())
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Text("This route is ready for 7-day, 30-day, and expired sections.")
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }

                if flaggedDocuments.isEmpty {
                    EmptyStateView(
                        systemImage: "checkmark.seal.fill",
                        title: "No urgent documents",
                        message: "Expiring and expired document groups will appear here."
                    )
                } else {
                    ForEach(flaggedDocuments) { document in
                        DocumentCard(
                            title: document.title,
                            category: document.category.rawValue,
                            expirationText: document.expirationText,
                            remainingText: document.remainingText,
                            status: document.status
                        )
                    }
                }
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Expiring")
    }
}
