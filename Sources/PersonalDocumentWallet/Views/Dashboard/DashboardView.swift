import SwiftData
import SwiftUI

struct DashboardView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(MockUserSession.self) private var session
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Environment(RouterPath.self) private var router
    @Query(sort: \WalletDocument.expirationDate) private var documents: [WalletDocument]

    private var viewModel: DashboardViewModel {
        DashboardViewModel(
            documents: documents,
            userName: session.currentUser?.fullName ?? "Demo User",
            plan: subscriptionService.state.plan,
            isPro: subscriptionService.state.isPro
        )
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                hero
                summaryMetrics
                categorySummary
                expiringPreview
                recentDocuments
                securityCard
                UpgradeCard(plan: viewModel.plan) {
                    togglePlan()
                }
                quickActions
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Dashboard")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    router.navigate(to: .search)
                } label: {
                    Image(systemName: "magnifyingglass")
                }
                .accessibilityLabel("Search")
            }
        }
        .task {
            DemoDataSeeder.seedIfNeeded(in: modelContext)
            subscriptionService.setDocumentCount(documents.count)
        }
        .onChange(of: documents.count) { _, newCount in
            subscriptionService.setDocumentCount(newCount)
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                    Text("Welcome, \(viewModel.userName)")
                        .font(.largeTitle.bold())
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("Your important personal documents are tracked locally with demo data and mock account state.")
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: AppTheme.Spacing.medium)
            }

            HStack(spacing: AppTheme.Spacing.small) {
                PlanBadge(plan: viewModel.plan)
                StatusBadge(status: .secure)
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        )
    }

    private var summaryMetrics: some View {
        VStack(spacing: AppTheme.Spacing.medium) {
            HStack(spacing: AppTheme.Spacing.medium) {
                SummaryMetricCard(
                    title: "Documents",
                    value: "\(viewModel.documentCount)",
                    systemImage: "doc.text.fill",
                    tint: AppTheme.ColorToken.primary
                )

                SummaryMetricCard(
                    title: "Expiring",
                    value: "\(viewModel.expiringSoonCount)",
                    systemImage: "clock.badge.exclamationmark.fill",
                    tint: AppTheme.ColorToken.warning
                )
            }

            HStack(spacing: AppTheme.Spacing.medium) {
                SummaryMetricCard(
                    title: "Categories",
                    value: "\(viewModel.categorySummaries.count)",
                    systemImage: "square.grid.2x2.fill",
                    tint: AppTheme.ColorToken.success
                )

                SummaryMetricCard(
                    title: "Plan",
                    value: viewModel.plan.rawValue,
                    systemImage: viewModel.isPro ? "crown.fill" : "person.crop.circle",
                    tint: viewModel.isPro ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary
                )
            }
        }
    }

    private var categorySummary: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            sectionHeader(title: "Category overview", systemImage: "square.grid.2x2.fill")

            if viewModel.categorySummaries.isEmpty {
                EmptyStateView(
                    systemImage: "folder.badge.plus",
                    title: "No categories yet",
                    message: "Demo data will populate category summaries after local seeding."
                )
            } else {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: AppTheme.Spacing.medium)], spacing: AppTheme.Spacing.medium) {
                    ForEach(viewModel.categorySummaries) { summary in
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                            Image(systemName: summary.category.systemImage)
                                .font(.title3)
                                .foregroundStyle(AppTheme.ColorToken.primary)

                            Text(summary.category.rawValue)
                                .font(.headline)
                                .foregroundStyle(AppTheme.ColorToken.primary)
                                .lineLimit(1)

                            Text("\(summary.count) documents")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(AppTheme.Spacing.large)
                        .background(AppTheme.ColorToken.cardBackground)
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
                        )
                    }
                }
            }
        }
    }

    private var expiringPreview: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            sectionHeader(title: "Needs attention", systemImage: "clock.badge.exclamationmark.fill")

            if viewModel.expiringSoonDocuments.isEmpty {
                EmptyStateView(
                    systemImage: "checkmark.seal.fill",
                    title: "No urgent documents",
                    message: "Documents expiring within 30 days or already expired will appear here."
                )
            } else {
                ForEach(viewModel.expiringSoonDocuments.prefix(3)) { document in
                    ExpiringPreviewCard(document: document) {
                        router.navigate(to: .documentDetail(document.id))
                    }
                }
            }
        }
    }

    private var recentDocuments: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            sectionHeader(title: "Recently added", systemImage: "clock.arrow.circlepath")

            if viewModel.recentDocuments.isEmpty {
                EmptyStateView(
                    systemImage: "doc.badge.plus",
                    title: "No documents yet",
                    message: "Add a document or keep demo data enabled to fill this area."
                )
            } else {
                VStack(spacing: 0) {
                    ForEach(viewModel.recentDocuments) { document in
                        RecentDocumentRow(document: document) {
                            router.navigate(to: .documentDetail(document.id))
                        }

                        if document.id != viewModel.recentDocuments.last?.id {
                            Divider()
                                .padding(.leading, 64)
                        }
                    }
                }
                .background(AppTheme.ColorToken.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                        .stroke(AppTheme.ColorToken.border, lineWidth: 1)
                )
            }
        }
    }

    private var securityCard: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: "lock.shield.fill")
                    .font(.title2)
                    .foregroundStyle(AppTheme.ColorToken.success)

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text("Security status")
                        .font(.headline)
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Text(viewModel.securitySummary)
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()
            }

            Button {
                router.navigate(to: .securitySettings)
            } label: {
                Label("Review security settings", systemImage: "lock.circle")
            }
            .buttonStyle(.secondaryApp)
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        )
    }

    private var quickActions: some View {
        VStack(spacing: AppTheme.Spacing.medium) {
            Button {
                router.navigate(to: .addDocument)
            } label: {
                Label("Add Document", systemImage: "plus")
            }
            .buttonStyle(.primaryApp)

            Button {
                router.navigate(to: .subscription)
            } label: {
                Label("View Subscription Plan", systemImage: "crown")
            }
            .buttonStyle(.secondaryApp)
        }
    }

    private func sectionHeader(title: String, systemImage: String) -> some View {
        HStack(spacing: AppTheme.Spacing.small) {
            Image(systemName: systemImage)
                .foregroundStyle(AppTheme.ColorToken.primary)

            Text(title)
                .font(.title2.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)

            Spacer()
        }
    }

    private func togglePlan() {
        if subscriptionService.state.isPro {
            subscriptionService.downgradeToFree()
        } else {
            subscriptionService.upgradeToPro()
        }
    }
}

#Preview {
    NavigationStack {
        DashboardView()
            .environment(MockUserSession(currentUser: .demo))
            .environment(MockSubscriptionService())
            .environment(RouterPath())
            .modelContainer(for: WalletDocument.self, inMemory: true)
    }
}
