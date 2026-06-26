import SwiftData
import SwiftUI

struct DocumentListView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(RouterPath.self) private var router
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Query(sort: \WalletDocument.expirationDate) private var documents: [WalletDocument]
    @State private var selectedCategory: DocumentCategory?

    private var viewModel: DocumentListViewModel {
        DocumentListViewModel(documents: documents, selectedCategory: selectedCategory)
    }

    var body: some View {
        List {
            Section {
                header
                categoryFilters
                planLimitCard
                documentCards
            }
            .listRowInsets(EdgeInsets(top: AppTheme.Spacing.medium, leading: AppTheme.Spacing.xLarge, bottom: AppTheme.Spacing.medium, trailing: AppTheme.Spacing.xLarge))
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Documents")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    router.navigate(to: .addDocument)
                } label: {
                    Image(systemName: "plus")
                }
                .accessibilityLabel("Add document")
            }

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
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: AppTheme.Spacing.small) {
                StatusBadge(status: .valid)

                if viewModel.expiringCount > 0 {
                    StatusBadge(status: .expiringSoon)
                }

                if viewModel.expiredCount > 0 {
                    StatusBadge(status: .expired)
                }
            }

            Text("\(documents.count) local documents tracked with SwiftData.")
                .font(.body)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
        }
    }

    private var categoryFilters: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: AppTheme.Spacing.small) {
                categoryFilterButton(title: "All", category: nil)

                ForEach(DocumentCategory.allCases) { category in
                    categoryFilterButton(title: category.rawValue, category: category)
                }
            }
        }
    }

    private func categoryFilterButton(title: String, category: DocumentCategory?) -> some View {
        Button {
            selectedCategory = category
        } label: {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .lineLimit(1)
                .padding(.horizontal, 14)
                .padding(.vertical, 9)
                .foregroundStyle(selectedCategory == category ? .white : AppTheme.ColorToken.primary)
                .background(selectedCategory == category ? AppTheme.ColorToken.primary : AppTheme.ColorToken.primarySoft)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    private var planLimitCard: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: subscriptionService.state.isPro ? "crown.fill" : "person.crop.circle")
                .font(.title3)
                .foregroundStyle(subscriptionService.state.isPro ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary)

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text(subscriptionService.state.limitText)
                    .font(.headline)
                    .foregroundStyle(AppTheme.ColorToken.primary)

                Text(subscriptionService.state.isPro ? "Mock Pro allows unlimited local documents." : "Upgrade to mock Pro if you hit the Free document limit.")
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

    private var documentCards: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            if viewModel.filteredDocuments.isEmpty {
                EmptyStateView(
                    systemImage: "doc.badge.plus",
                    title: "No documents here",
                    message: "Try another category or add a new document."
                )
            } else {
                ForEach(viewModel.filteredDocuments) { document in
                    documentRow(document)
                }
            }
        }
    }

    private func documentRow(_ document: WalletDocument) -> some View {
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
        .swipeActions(edge: .trailing) {
            Button(role: .destructive) {
                delete(document)
            } label: {
                Label("Delete", systemImage: "trash")
            }
        }
    }

    private func delete(_ document: WalletDocument) {
        modelContext.delete(document)
        try? modelContext.save()
        subscriptionService.setDocumentCount(max(documents.count - 1, 0))
    }
}

#Preview {
    NavigationStack {
        DocumentListView()
            .environment(RouterPath())
            .environment(MockSubscriptionService())
            .modelContainer(for: WalletDocument.self, inMemory: true)
    }
}
