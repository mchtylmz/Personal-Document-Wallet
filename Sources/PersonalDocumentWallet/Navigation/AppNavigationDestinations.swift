import SwiftUI

extension View {
    func withAppNavigationDestinations() -> some View {
        navigationDestination(for: AppRoute.self) { route in
            switch route {
            case .addDocument:
                PlaceholderFeatureView(
                    title: "Add Document",
                    systemImage: "plus.circle.fill",
                    message: "The native add document form is planned for Adim 10."
                )
            case .documentDetail(let documentID):
                PlaceholderFeatureView(
                    title: "Document Detail",
                    systemImage: "doc.text.magnifyingglass",
                    message: "Document detail routing is ready for \(documentID.uuidString.prefix(8))."
                )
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
