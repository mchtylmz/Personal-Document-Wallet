import SwiftData
import SwiftUI

struct CategoriesView: View {
    @Environment(RouterPath.self) private var router
    @Query(sort: \WalletDocument.expirationDate) private var documents: [WalletDocument]
    @State private var selectedCategory: DocumentCategory = .passport

    private var viewModel: CategoriesViewModel {
        CategoriesViewModel(documents: documents, selectedCategory: selectedCategory)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                header
                categoryChips
                categoryGrid
                selectedCategoryDocuments
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Categories")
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
            Text("Browse local documents by passport, visa, insurance, warranty, subscription, invoice, contract, and other groups.")
                .font(.body)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var categoryChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: AppTheme.Spacing.small) {
                ForEach(DocumentCategory.allCases) { category in
                    CategoryChip(category: category, isSelected: selectedCategory == category) {
                        selectedCategory = category
                    }
                }
            }
        }
    }

    private var categoryGrid: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 148), spacing: AppTheme.Spacing.medium)], spacing: AppTheme.Spacing.medium) {
            ForEach(DocumentCategory.allCases) { category in
                CategorySummaryCard(
                    category: category,
                    count: viewModel.documentCount(for: category),
                    urgentCount: viewModel.urgentCount(for: category),
                    isSelected: selectedCategory == category
                ) {
                    selectedCategory = category
                }
            }
        }
    }

    private var selectedCategoryDocuments: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack {
                Text(selectedCategory.rawValue)
                    .font(.title2.bold())
                    .foregroundStyle(AppTheme.ColorToken.primary)

                Spacer()

                Text("\(viewModel.selectedDocuments.count)")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 5)
                    .background(AppTheme.ColorToken.primarySoft)
                    .clipShape(Capsule())
            }

            if viewModel.selectedDocuments.isEmpty {
                EmptyStateView(
                    systemImage: selectedCategory.systemImage,
                    title: "No \(selectedCategory.rawValue.lowercased()) documents",
                    message: "Documents added in this category will appear here."
                )
            } else {
                ForEach(viewModel.selectedDocuments) { document in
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
}

#Preview {
    NavigationStack {
        CategoriesView()
            .environment(RouterPath())
            .modelContainer(for: WalletDocument.self, inMemory: true)
    }
}
