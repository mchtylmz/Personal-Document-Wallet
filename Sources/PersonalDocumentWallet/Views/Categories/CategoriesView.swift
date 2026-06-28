import SwiftData
import SwiftUI

struct CategoriesView: View {
    @Environment(RouterPath.self) private var router
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Query(sort: \WalletDocument.expirationDate) private var documents: [WalletDocument]
    @State private var selectedCategory: DocumentCategory = .passport
    @State private var selectedCustomCategory: String?
    @State private var customCategories: [String] = []
    @State private var newCategoryName = ""
    @State private var isShowingAddCategory = false
    @State private var isShowingProCategoryAlert = false
    @State private var categoryDocumentSelection: CategoryDocumentSelection?

    private var viewModel: CategoriesViewModel {
        CategoriesViewModel(documents: documents, selectedCategory: selectedCategory)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                categoryGrid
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
        .alert("Pro required", isPresented: $isShowingProCategoryAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Upgrade to Pro for $1") {
                subscriptionService.upgradeToPro()
            }
        } message: {
            Text("Custom categories are available for Pro users. Free users can preview the option here.")
        }
        .sheet(isPresented: $isShowingAddCategory) {
            addCategorySheet
        }
        .fullScreenCover(item: $categoryDocumentSelection) { selection in
            CategoryDocumentsModal(selection: selection) { document in
                categoryDocumentSelection = nil

                DispatchQueue.main.asyncAfter(deadline: .now() + 0.16) {
                    router.navigate(to: .documentDetail(document.id))
                }
            }
        }
    }

    private var categoryGrid: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 158), spacing: AppTheme.Spacing.medium)], spacing: AppTheme.Spacing.medium) {
            ForEach(DocumentCategory.allCases) { category in
                CategorySummaryCard(
                    category: category,
                    count: viewModel.documentCount(for: category),
                    urgentCount: viewModel.urgentCount(for: category),
                    isSelected: selectedCustomCategory == nil && selectedCategory == category
                ) {
                    select(category: category)
                }
            }

            ForEach(customCategories, id: \.self) { category in
                CustomCategorySummaryCard(
                    title: category,
                    isSelected: selectedCustomCategory == category
                ) {
                    select(customCategory: category)
                }
            }

            AddCategoryCard(isPro: subscriptionService.state.isPro) {
                if subscriptionService.state.isPro {
                    newCategoryName = ""
                    isShowingAddCategory = true
                } else {
                    isShowingProCategoryAlert = true
                }
            }
        }
    }

    private var addCategorySheet: some View {
        NavigationStack {
            Form {
                Section("New category") {
                    TextField("Category name", text: $newCategoryName)
                        .textInputAutocapitalization(.words)
                }
            }
            .navigationTitle("Add Category")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isShowingAddCategory = false
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        addCustomCategory()
                    }
                    .disabled(newCategoryName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
        .presentationDetents([.medium])
    }

    private func addCustomCategory() {
        let normalizedName = newCategoryName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard normalizedName.isEmpty == false else { return }

        if customCategories.contains(normalizedName) == false {
            customCategories.append(normalizedName)
        }

        withAnimation(.snappy(duration: 0.24)) {
            selectedCustomCategory = normalizedName
        }

        isShowingAddCategory = false
    }

    private func select(category: DocumentCategory) {
        withAnimation(.snappy(duration: 0.24)) {
            selectedCategory = category
            selectedCustomCategory = nil
        }

        categoryDocumentSelection = CategoryDocumentSelection(
            title: category.rawValue,
            systemImage: category.systemImage,
            documents: documents(for: category),
            emptyMessage: "Documents added in this category will appear here."
        )
    }

    private func select(customCategory: String) {
        withAnimation(.snappy(duration: 0.24)) {
            selectedCustomCategory = customCategory
        }

        categoryDocumentSelection = CategoryDocumentSelection(
            title: customCategory,
            systemImage: "folder.badge.plus",
            documents: [],
            emptyMessage: "Custom category documents will appear here when category mapping is connected."
        )
    }

    private func documents(for category: DocumentCategory) -> [WalletDocument] {
        documents
            .filter { $0.category == category }
            .sorted { $0.expirationDate < $1.expirationDate }
    }
}

private struct CategoryDocumentSelection: Identifiable {
    let id = UUID()
    let title: String
    let systemImage: String
    let documents: [WalletDocument]
    let emptyMessage: String
}

private struct CategoryDocumentsModal: View {
    @Environment(\.dismiss) private var dismiss
    let selection: CategoryDocumentSelection
    let openDocument: (WalletDocument) -> Void

    @State private var visibleCount = 0
    @State private var isLoadingMore = false

    private let pageSize = 8

    private var visibleDocuments: [WalletDocument] {
        Array(selection.documents.prefix(visibleCount))
    }

    private var hasMoreDocuments: Bool {
        visibleCount < selection.documents.count
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.ColorToken.screenBackground
                    .ignoresSafeArea()

                ScrollView {
                    LazyVStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                        header

                        if selection.documents.isEmpty {
                            EmptyStateView(
                                systemImage: selection.systemImage,
                                title: "No \(selection.title.lowercased()) documents",
                                message: selection.emptyMessage
                            )
                            .padding(.top, AppTheme.Spacing.large)
                        } else {
                            ForEach(visibleDocuments) { document in
                                Button {
                                    openDocument(document)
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
                                .onAppear {
                                    loadMoreIfNeeded(currentDocument: document)
                                }
                            }

                            loadingFooter
                        }
                    }
                    .padding(AppTheme.Spacing.xLarge)
                }
            }
            .navigationTitle(selection.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.footnote.weight(.bold))
                            .foregroundStyle(.primary)
                            .frame(width: 34, height: 34)
                            .background(AppTheme.ColorToken.cardBackground)
                            .clipShape(Circle())
                    }
                    .accessibilityLabel("Close category documents")
                }
            }
        }
        .onAppear {
            visibleCount = min(pageSize, selection.documents.count)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: selection.systemImage)
                    .font(.title2.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)
                    .frame(width: 56, height: 56)
                    .background(AppTheme.ColorToken.primarySoft)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(selection.title)
                        .font(.largeTitle.bold())
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Text(selection.documents.isEmpty ? "No documents in this category yet." : "Browse documents saved under this category.")
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 0)
            }

            HStack(spacing: AppTheme.Spacing.small) {
                CategoryMetricPill(
                    title: "\(selection.documents.count)",
                    subtitle: "documents",
                    systemImage: "doc.text.fill",
                    tint: AppTheme.ColorToken.primary
                )

                CategoryMetricPill(
                    title: "\(selection.documents.filter { $0.status == .expiringSoon || $0.status == .expired }.count)",
                    subtitle: "attention",
                    systemImage: "bell.badge.fill",
                    tint: AppTheme.ColorToken.warning
                )
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: AppTheme.Shadow.cardColor, radius: 14, y: 8)
    }

    @ViewBuilder
    private var loadingFooter: some View {
        if isLoadingMore {
            HStack {
                Spacer()
                ProgressView()
                    .tint(AppTheme.ColorToken.primary)
                Spacer()
            }
            .padding(.vertical, AppTheme.Spacing.large)
        } else if hasMoreDocuments {
            Text("More documents will load as you scroll.")
                .font(.footnote)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.vertical, AppTheme.Spacing.medium)
        }
    }

    private func loadMoreIfNeeded(currentDocument: WalletDocument) {
        guard let lastDocument = visibleDocuments.last,
              lastDocument.id == currentDocument.id,
              hasMoreDocuments,
              isLoadingMore == false else {
            return
        }

        isLoadingMore = true

        Task {
            try? await Task.sleep(for: .milliseconds(450))
            visibleCount = min(visibleCount + pageSize, selection.documents.count)
            isLoadingMore = false
        }
    }
}

private struct CategoryMetricPill: View {
    let title: String
    let subtitle: String
    let systemImage: String
    let tint: Color

    var body: some View {
        HStack(spacing: AppTheme.Spacing.small) {
            Image(systemName: systemImage)
                .font(.caption.weight(.bold))
                .foregroundStyle(tint)

            VStack(alignment: .leading, spacing: 1) {
                Text(title)
                    .font(.headline.bold())
                    .foregroundStyle(.primary)

                Text(subtitle)
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
            }
        }
        .padding(.horizontal, AppTheme.Spacing.medium)
        .padding(.vertical, AppTheme.Spacing.small)
        .background(tint.opacity(0.1))
        .clipShape(Capsule())
    }
}

private struct CustomCategorySummaryCard: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            CategoryCardShell(
                title: title,
                count: 0,
                systemImage: "folder.badge.plus",
                tint: AppTheme.ColorToken.pro,
                isSelected: isSelected,
                badgeText: "Custom"
            )
        }
        .buttonStyle(.plain)
    }
}

private struct AddCategoryCard: View {
    let isPro: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: AppTheme.Spacing.small) {
                Image(systemName: isPro ? "plus" : "lock.fill")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(isPro ? AppTheme.ColorToken.primary : AppTheme.ColorToken.pro)
                    .frame(width: 38, height: 38)
                    .background((isPro ? AppTheme.ColorToken.primary : AppTheme.ColorToken.pro).opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                VStack(alignment: .leading, spacing: 5) {
                    Text("New Category")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.82)

                    Text(isPro ? "Create custom group" : "Pro feature")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(isPro ? AppTheme.ColorToken.secondaryText : AppTheme.ColorToken.pro)
                        .lineLimit(1)
                }

                Spacer(minLength: 0)
            }
            .frame(minHeight: 86)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(AppTheme.Spacing.medium)
            .background(AppTheme.ColorToken.cardBackground.opacity(isPro ? 1 : 0.72))
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                    .stroke((isPro ? AppTheme.ColorToken.border : AppTheme.ColorToken.pro.opacity(0.28)), lineWidth: 1)
            )
            .shadow(color: AppTheme.Shadow.cardColor, radius: 7, x: 0, y: 4)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        CategoriesView()
            .environment(RouterPath())
            .environment(MockSubscriptionService())
            .modelContainer(for: WalletDocument.self, inMemory: true)
    }
}
