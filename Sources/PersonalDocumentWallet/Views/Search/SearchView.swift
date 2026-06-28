import SwiftData
import SwiftUI

struct SearchView: View {
    @Environment(RouterPath.self) private var router
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Query(sort: \WalletDocument.expirationDate) private var documents: [WalletDocument]
    @State private var searchText = ""
    @State private var selectedCategory: DocumentCategory?

    private var viewModel: SearchViewModel {
        SearchViewModel(documents: documents, query: searchText, selectedCategory: selectedCategory)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                searchHero
                categoryFilters
                advancedSearchNote
                results
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Search")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var searchHero: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: "magnifyingglass")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)
                    .frame(width: 54, height: 54)
                    .background(AppTheme.ColorToken.primarySoft)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text("Find documents")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.primary)

                    Text("Search by name, category, description or secure note.")
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            HStack(spacing: AppTheme.Spacing.medium) {
                Image(systemName: "doc.text.magnifyingglass")
                    .font(.headline.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)

                TextField("Passport, insurance, invoice...", text: $searchText)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .submitLabel(.search)

                if searchText.isEmpty == false {
                    Button {
                        searchText = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    }
                    .accessibilityLabel("Clear search")
                }
            }
            .padding(AppTheme.Spacing.large)
            .background(Color(uiColor: .secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))

            HStack(spacing: AppTheme.Spacing.small) {
                SearchSummaryChip(title: "\(documents.count) docs", systemImage: "doc.text.fill", tint: AppTheme.ColorToken.primary)
                SearchSummaryChip(title: "\(viewModel.categoryCount) categories", systemImage: "folder.fill", tint: AppTheme.ColorToken.success)
                SearchSummaryChip(title: "\(viewModel.suggestedDocuments.count) attention", systemImage: "bell.badge.fill", tint: AppTheme.ColorToken.warning)
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(
            LinearGradient(
                colors: [
                    AppTheme.ColorToken.cardBackground,
                    AppTheme.ColorToken.primarySoft.opacity(0.45)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(Color.white.opacity(0.5), lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 16, y: 10)
    }

    private var categoryFilters: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            sectionHeader(title: "Filter by category", systemImage: "slider.horizontal.3")

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppTheme.Spacing.small) {
                    categoryChip(title: "All", systemImage: "square.grid.2x2", category: nil)

                    ForEach(DocumentCategory.allCases) { category in
                        categoryChip(title: category.rawValue, systemImage: category.systemImage, category: category)
                    }
                }
            }
        }
    }

    private func categoryChip(title: String, systemImage: String, category: DocumentCategory?) -> some View {
        let isSelected = selectedCategory == category

        return Button {
            withAnimation(.snappy(duration: 0.2)) {
                selectedCategory = category
            }
        } label: {
            Label(title, systemImage: systemImage)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(isSelected ? .white : AppTheme.ColorToken.primary)
                .lineLimit(1)
                .padding(.horizontal, AppTheme.Spacing.medium)
                .padding(.vertical, AppTheme.Spacing.small)
                .background(isSelected ? AppTheme.ColorToken.primary : AppTheme.ColorToken.cardBackground)
                .clipShape(Capsule())
                .overlay(
                    Capsule()
                        .stroke(isSelected ? AppTheme.ColorToken.primary.opacity(0.25) : AppTheme.ColorToken.border, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }

    private var advancedSearchNote: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: subscriptionService.state.isPro ? "line.3.horizontal.decrease.circle.fill" : "lock.fill")
                .font(.headline.weight(.bold))
                .foregroundStyle(subscriptionService.state.isPro ? AppTheme.ColorToken.success : AppTheme.ColorToken.pro)
                .frame(width: 42, height: 42)
                .background((subscriptionService.state.isPro ? AppTheme.ColorToken.success : AppTheme.ColorToken.pro).opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                HStack(spacing: AppTheme.Spacing.small) {
                    Text("Advanced filters")
                        .font(.headline.bold())
                        .foregroundStyle(.primary)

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
        .shadow(color: AppTheme.Shadow.cardColor, radius: 8, y: 4)
    }

    private var results: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            sectionHeader(title: resultTitle, systemImage: viewModel.isFiltering ? "checkmark.circle.fill" : "sparkles")

            if viewModel.isFiltering == false {
                suggestedResults
            } else if viewModel.results.isEmpty {
                EmptyStateView(
                    systemImage: "doc.text.magnifyingglass",
                    title: "No matches",
                    message: "Try another keyword or remove the category filter."
                )
            } else {
                resultList(viewModel.results)
            }
        }
    }

    private var suggestedResults: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            if viewModel.suggestedDocuments.isEmpty {
                EmptyStateView(
                    systemImage: "magnifyingglass",
                    title: "Start typing",
                    message: "Use search or choose a category to find a local document."
                )
            } else {
                Text("Attention suggestions")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .textCase(.uppercase)

                resultList(viewModel.suggestedDocuments)
            }
        }
    }

    private func resultList(_ documents: [WalletDocument]) -> some View {
        VStack(spacing: AppTheme.Spacing.medium) {
            ForEach(documents) { document in
                Button {
                    router.navigate(to: .documentDetail(document.id))
                } label: {
                    SearchResultRow(document: document)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func sectionHeader(title: String, systemImage: String) -> some View {
        HStack(spacing: AppTheme.Spacing.small) {
            Image(systemName: systemImage)
                .foregroundStyle(AppTheme.ColorToken.primary)

            Text(title)
                .font(.headline.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)

            Spacer()
        }
    }

    private var resultTitle: String {
        guard viewModel.isFiltering else {
            return "Suggested"
        }

        return "\(viewModel.results.count) results"
    }
}

private struct SearchSummaryChip: View {
    let title: String
    let systemImage: String
    let tint: Color

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.caption.weight(.bold))
            .foregroundStyle(tint)
            .lineLimit(1)
            .minimumScaleFactor(0.82)
            .padding(.horizontal, AppTheme.Spacing.medium)
            .padding(.vertical, AppTheme.Spacing.small)
            .background(tint.opacity(0.1))
            .clipShape(Capsule())
    }
}

private struct SearchResultRow: View {
    let document: WalletDocument

    var body: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            Image(systemName: document.category.systemImage)
                .font(.headline.weight(.bold))
                .foregroundStyle(document.status.color)
                .frame(width: 44, height: 44)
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

            StatusBadge(status: document.status)
        }
        .padding(AppTheme.Spacing.medium)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(document.status.color.opacity(0.14), lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 8, y: 4)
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
