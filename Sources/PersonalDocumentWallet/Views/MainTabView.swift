import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: AppTab = .dashboard
    @State private var tabRouter = TabRouter()

    var body: some View {
        TabView(selection: $selectedTab) {
            ForEach(AppTab.allCases) { tab in
                NavigationStack(path: tabRouter.binding(for: tab)) {
                    tabContent(for: tab)
                        .withAppNavigationDestinations()
                }
                .environment(tabRouter.router(for: tab))
                .tabItem {
                    Label(tab.title, systemImage: tab.systemImage)
                }
                .tag(tab)
            }
        }
        .tint(AppTheme.ColorToken.primary)
    }

    @ViewBuilder
    private func tabContent(for tab: AppTab) -> some View {
        switch tab {
        case .dashboard:
            DashboardView()
        case .documents:
            DocumentListPlaceholderView()
        case .expiring:
            ExpiringSoonPlaceholderView()
        case .categories:
            CategoriesPlaceholderView()
        case .profile:
            ProfilePlaceholderView()
        }
    }
}

#Preview {
    MainTabView()
        .environment(MockUserSession(currentUser: .demo))
        .environment(MockSubscriptionService())
        .modelContainer(for: WalletDocument.self, inMemory: true)
}
