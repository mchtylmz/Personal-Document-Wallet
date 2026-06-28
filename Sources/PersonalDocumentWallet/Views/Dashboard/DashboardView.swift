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
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                homeHero
                featuredActions
                priorityPreview
                recentDocuments
            }
            .padding(.horizontal, AppTheme.Spacing.large)
            .padding(.top, AppTheme.Spacing.medium)
            .padding(.bottom, AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground.ignoresSafeArea())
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

    private var homeHero: some View {
        Button {
            if let firstAttentionDocument = viewModel.expiringSoonDocuments.first {
                router.navigate(to: .documentDetail(firstAttentionDocument.id))
            } else {
                router.navigate(to: .search)
            }
        } label: {
            ModernHomeHeroCard(
                greeting: "Hi, \(viewModel.userName.components(separatedBy: " ").first ?? viewModel.userName)",
                statusTitle: viewModel.expiringSoonCount > 0 ? "\(viewModel.expiringSoonCount) needs attention" : "Everything looks good",
                statusSubtitle: viewModel.expiringSoonCount > 0 ? "Your next important document is ready to review." : "No urgent expiry dates in your wallet today.",
                documentCount: viewModel.documentCount,
                attentionCount: viewModel.expiringSoonCount,
                plan: viewModel.plan,
                needsAttention: viewModel.expiringSoonCount > 0,
                tint: statusTint
            )
        }
        .buttonStyle(.plain)
    }

    private var priorityPreview: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
            sectionHeader(title: "Next")
            if viewModel.expiringSoonDocuments.isEmpty {
                CalmHomeEmptyCard {
                    router.navigate(to: .addDocument)
                }
            } else {
                VStack(spacing: 0) {
                    ForEach(viewModel.expiringSoonDocuments.prefix(2)) { document in
                        MinimalDocumentRow(document: document, showsStatus: true) {
                            router.navigate(to: .documentDetail(document.id))
                        }

                        if document.id != viewModel.expiringSoonDocuments.prefix(2).last?.id {
                            Divider()
                                .padding(.leading, 56)
                        }
                    }
                }
                .homeListGroup()
            }
        }
    }

    private var recentDocuments: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
            sectionHeader(title: "Recent")

            if viewModel.recentDocuments.isEmpty {
                EmptyStateView(
                    systemImage: "doc.badge.plus",
                    title: "No documents yet",
                    message: "Add a document or keep demo data enabled to fill this area."
                )
            } else {
                VStack(spacing: 0) {
                    ForEach(viewModel.recentDocuments) { document in
                        MinimalDocumentRow(document: document, showsStatus: false) {
                            router.navigate(to: .documentDetail(document.id))
                        }

                        if document.id != viewModel.recentDocuments.last?.id {
                            Divider()
                                .padding(.leading, 56)
                        }
                    }
                }
                .homeListGroup()
            }
        }
    }

    private var featuredActions: some View {
        HStack(spacing: AppTheme.Spacing.small) {
            DecoratedHomeAction(
                title: "Add",
                subtitle: "Track a document",
                systemImage: "plus",
                tint: AppTheme.ColorToken.primary
            ) {
                router.navigate(to: .addDocument)
            }

            DecoratedHomeAction(
                title: "Find",
                subtitle: "Search wallet",
                systemImage: "magnifyingglass",
                tint: AppTheme.ColorToken.success
            ) {
                router.navigate(to: .search)
            }
        }
    }

    private func sectionHeader(title: String) -> some View {
        HStack(spacing: AppTheme.Spacing.small) {
            Text(title)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.primary)

            Spacer()
        }
    }

    private var statusTint: Color {
        viewModel.expiringSoonCount > 0 ? AppTheme.ColorToken.warning : AppTheme.ColorToken.success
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
