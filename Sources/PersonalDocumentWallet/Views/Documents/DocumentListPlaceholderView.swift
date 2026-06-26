import SwiftData
import SwiftUI

struct DocumentListPlaceholderView: View {
    @Environment(RouterPath.self) private var router
    @Query(sort: \WalletDocument.expirationDate) private var documents: [WalletDocument]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                header

                ForEach(documents) { document in
                    Button {
                        router.navigate(to: .documentDetail(document.id))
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
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Documents")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    router.navigate(to: .search)
                } label: {
                    Image(systemName: "magnifyingglass")
                }
                .accessibilityLabel("Search documents")
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            Text("All documents")
                .font(.largeTitle.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)

            Text("Document list routing is ready. The full list, filters, swipe actions, and detail screen continue in later steps.")
                .font(.body)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
