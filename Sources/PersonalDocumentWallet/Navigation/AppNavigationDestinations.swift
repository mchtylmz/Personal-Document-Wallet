import SwiftUI

extension View {
    func withAppNavigationDestinations() -> some View {
        navigationDestination(for: AppRoute.self) { route in
            switch route {
            case .addDocument:
                AddDocumentView()
            case .documentDetail(let documentID):
                DocumentDetailView(documentID: documentID)
            case .search:
                PlaceholderFeatureView(
                    title: "Search",
                    systemImage: "magnifyingglass",
                    message: "Search routing is ready for the categories and search step."
                )
            case .secureNotes:
                PlaceholderFeatureView(
                    title: "Secure Notes",
                    systemImage: "lock.shield.fill",
                    message: "Secure notes are planned as a Pro-aware screen."
                )
            case .subscription:
                SubscriptionView()
            case .securitySettings:
                PlaceholderFeatureView(
                    title: "Security Settings",
                    systemImage: "lock.circle.fill",
                    message: "PIN and biometric placeholders will live here."
                )
            case .notificationSettings:
                PlaceholderFeatureView(
                    title: "Notification Settings",
                    systemImage: "bell.badge.fill",
                    message: "UserNotifications reminder preferences will live here."
                )
            case .about:
                PlaceholderFeatureView(
                    title: "About",
                    systemImage: "info.circle.fill",
                    message: "Project and repository information will be expanded in the About screen."
                )
            }
        }
    }
}
