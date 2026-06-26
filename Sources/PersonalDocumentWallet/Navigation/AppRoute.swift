import Foundation

enum AppRoute: Hashable {
    case addDocument
    case documentDetail(UUID)
    case search
    case secureNotes
    case subscription
    case appearance
    case securitySettings
    case notificationSettings
    case about
}
