import Foundation

enum AppRoute: Hashable {
    case addDocument
    case documentDetail(UUID)
    case search
    case secureNotes
    case subscription
    case securitySettings
    case notificationSettings
    case about
}
