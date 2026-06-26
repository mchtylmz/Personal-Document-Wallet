import SwiftData
import SwiftUI

struct DashboardView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(MockUserSession.self) private var session
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Environment(RouterPath.self) private var router
    @Query(sort: \WalletDocument.expirationDate) private var documents: [WalletDocument]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                header
                authStatus
                subscriptionStatus
                documentSummary
                demoDocuments
                quickActions
                EmptyStateView(
                    systemImage: "lock.shield",
                    title: "Secure notes are planned",
                    message: "PIN, biometric lock, reminders, mock auth, and mock subscription features will be added in the next steps."
                )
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

    private var header: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                    Text(AppInfo.displayName)
                        .font(.largeTitle.bold())
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("Native iOS foundation and design system are ready.")
                        .font(.title3)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }

                Spacer(minLength: AppTheme.Spacing.medium)
            }

            HStack {
                PlanBadge(plan: subscriptionService.state.plan)
                StatusBadge(status: .secure)
            }
        }
    }

    private var authStatus: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(alignment: .top) {
                Image(systemName: session.isAuthenticated ? "person.crop.circle.fill.badge.checkmark" : "person.crop.circle.badge.questionmark")
                    .font(.title2)
                    .foregroundStyle(AppTheme.ColorToken.primary)

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(session.isAuthenticated ? "Mock session active" : "Mock session ready")
                        .font(.headline)

                    Text(session.currentUser?.email ?? "Login, register, and forgot password logic is wired for upcoming auth screens.")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()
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

    private var subscriptionStatus: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(alignment: .top) {
                Image(systemName: subscriptionService.state.isPro ? "crown.fill" : "crown")
                    .font(.title2)
                    .foregroundStyle(subscriptionService.state.isPro ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary)

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(subscriptionService.state.isPro ? "Mock Pro active" : "Mock Free active")
                        .font(.headline)

                    Text(subscriptionService.state.limitText)
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()

                Button {
                    if subscriptionService.state.isPro {
                        subscriptionService.downgradeToFree()
                    } else {
                        subscriptionService.upgradeToPro()
                    }
                } label: {
                    Image(systemName: subscriptionService.state.isPro ? "arrow.down.circle" : "arrow.up.circle.fill")
                        .font(.title2)
                }
                .buttonStyle(.plain)
                .foregroundStyle(subscriptionService.state.isPro ? AppTheme.ColorToken.secondaryText : AppTheme.ColorToken.pro)
                .accessibilityLabel(subscriptionService.state.isPro ? "Switch to mock Free" : "Switch to mock Pro")
            }

            ProLockView(
                feature: .secureNotes,
                isLocked: !subscriptionService.canAccess(.secureNotes)
            ) {
                subscriptionService.upgradeToPro()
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

    private var documentSummary: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            metricCard(title: "Documents", value: "\(documents.count)", systemImage: "doc.text.fill")
            metricCard(title: "Expiring", value: "\(expiringSoonCount)", systemImage: "clock.badge.exclamationmark.fill")
        }
    }

    private var demoDocuments: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack {
                Text("Demo documents")
                    .font(.title2.bold())
                    .foregroundStyle(AppTheme.ColorToken.primary)

                Spacer()

                StatusBadge(status: documents.isEmpty ? .pro : .valid)
            }

            if documents.isEmpty {
                EmptyStateView(
                    systemImage: "doc.badge.plus",
                    title: "Demo data is being prepared",
                    message: "Local-first sample documents will appear here after SwiftData seeding completes."
                )
            } else {
                ForEach(documents.prefix(4)) { document in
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

    private func metricCard(title: String, value: String, systemImage: String) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
            Image(systemName: systemImage)
                .font(.headline)
                .foregroundStyle(AppTheme.ColorToken.primary)

            Text(value)
                .font(.title.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)

            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .textCase(.uppercase)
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

    private var expiringSoonCount: Int {
        documents.filter { $0.status == .expiringSoon || $0.status == .expired }.count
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
