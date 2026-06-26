import Foundation

@MainActor
@Observable
final class MockSubscriptionService {
    private(set) var state: SubscriptionState

    init(state: SubscriptionState = .freeDemo) {
        self.state = state
    }

    func upgradeToPro() {
        state.plan = .pro
    }

    func downgradeToFree() {
        state.plan = .free
    }

    func setDocumentCount(_ count: Int) {
        state.documentCount = max(count, 0)
    }

    func canAccess(_ feature: PlanFeature) -> Bool {
        state.canAccess(feature)
    }
}
