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
                summaryHeader
                summaryMetrics
                quickActions
                expiringPreview
                recentDocuments
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Home")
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

    private var summaryHeader: some View {
        HStack(alignment: .center, spacing: AppTheme.Spacing.medium) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text("Summary")
                    .font(.title2.bold())
                    .foregroundStyle(.primary)

                Text(viewModel.expiringSoonCount > 0 ? "\(viewModel.expiringSoonCount) document needs attention soon" : "Everything looks calm")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
            }

            Spacer()

            PlanBadge(plan: viewModel.plan)
        }
    }

    private var summaryMetrics: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            SummaryMetricCard(
                title: "Documents",
                value: "\(viewModel.documentCount)",
                systemImage: "doc.text.fill",
                tint: AppTheme.ColorToken.primary
            )

            SummaryMetricCard(
                title: "Attention",
                value: "\(viewModel.expiringSoonCount)",
                systemImage: "clock.badge.exclamationmark.fill",
                tint: viewModel.expiringSoonCount > 0 ? AppTheme.ColorToken.warning : AppTheme.ColorToken.success
            )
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

    private var quickActions: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            Button {
                router.navigate(to: .addDocument)
            } label: {
                Label("Add Document", systemImage: "plus")
            }
            .buttonStyle(.primaryApp)

            Button {
                router.navigate(to: .search)
            } label: {
                Label("Search", systemImage: "magnifyingglass")
            }
            .buttonStyle(.secondaryApp)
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
