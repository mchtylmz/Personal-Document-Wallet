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
                SearchView()
            case .secureNotes:
                SecureNotesView()
            case .subscription:
                SubscriptionView()
            case .appearance:
                AppearanceView()
            case .securitySettings:
                SecuritySettingsView()
            case .notificationSettings:
                NotificationSettingsView()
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
