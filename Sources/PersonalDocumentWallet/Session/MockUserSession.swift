import Foundation

@MainActor
@Observable
final class MockUserSession {
    private(set) var currentUser: MockUser?
    var hasCompletedOnboarding: Bool

    var isAuthenticated: Bool {
        currentUser != nil
    }

    init(currentUser: MockUser? = nil, hasCompletedOnboarding: Bool = false) {
        self.currentUser = currentUser
        self.hasCompletedOnboarding = hasCompletedOnboarding
    }

    func signIn(as user: MockUser) {
        currentUser = user
    }

    func signOut() {
        currentUser = nil
    }

    func completeOnboarding() {
        hasCompletedOnboarding = true
    }
}

