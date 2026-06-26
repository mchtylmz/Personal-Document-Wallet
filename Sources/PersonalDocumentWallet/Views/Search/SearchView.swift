import SwiftData
import SwiftUI

struct SearchView: View {
    @Environment(RouterPath.self) private var router
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Query(sort: \WalletDocument.expirationDate) private var documents: [WalletDocument]
    @State private var searchText = ""

    private var viewModel: SearchViewModel {
        SearchViewModel(documents: documents, query: searchText)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                header
                advancedSearchNote
                results
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Search")
        .searchable(text: $searchText, prompt: "Document, category, description, note")
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            Text("Search local demo data across document name, category, description, and secure note fields.")
                .font(.body)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var advancedSearchNote: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: subscriptionService.state.isPro ? "line.3.horizontal.decrease.circle.fill" : "lock.fill")
                .font(.title3)
                .foregroundStyle(subscriptionService.state.isPro ? AppTheme.ColorToken.success : AppTheme.ColorToken.pro)

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                HStack(spacing: AppTheme.Spacing.small) {
                    Text("Advanced filters")
                        .font(.headline)
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    PlanBadge(plan: .pro)
                }

                Text("Date ranges, attachment status, and multi-category filters are planned as Pro candidates.")
                    .font(.subheadline)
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
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        )
    }

    private var results: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            Text(resultTitle)
                .font(.title2.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)

            if viewModel.hasQuery == false {
                EmptyStateView(
                    systemImage: "magnifyingglass",
                    title: "Start typing",
                    message: "Use the search field to find a document by name, category, description, or note."
                )
            } else if viewModel.results.isEmpty {
                EmptyStateView(
                    systemImage: "doc.text.magnifyingglass",
                    title: "No matches",
                    message: "Try another keyword or search by category name."
                )
            } else {
                ForEach(viewModel.results) { document in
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
        }
    }

    private var resultTitle: String {
        guard viewModel.hasQuery else {
            return "Ready"
        }

        return "\(viewModel.results.count) results"
    }
}

#Preview {
    NavigationStack {
        SearchView()
            .environment(RouterPath())
            .environment(MockSubscriptionService())
            .modelContainer(for: WalletDocument.self, inMemory: true)
    }
}
