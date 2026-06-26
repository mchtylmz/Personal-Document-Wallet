import Foundation

@MainActor
@Observable
final class SubscriptionViewModel {
    private let subscriptionService: MockSubscriptionService

    var selectedFeature: PlanFeature?

    var state: SubscriptionState {
        subscriptionService.state
    }

    var planTitle: String {
        state.isPro ? "Pro plan active" : "Free plan active"
    }

    var planSummary: String {
        if state.isPro {
            return "Mock Pro is enabled. StoreKit and real billing remain a future implementation."
        }

        return "Mock Free is enabled with local limits and visible Pro locks."
    }

    init(subscriptionService: MockSubscriptionService) {
        self.subscriptionService = subscriptionService
    }

    func isLocked(_ feature: PlanFeature) -> Bool {
        !subscriptionService.canAccess(feature)
    }

    func upgradeToPro() {
        subscriptionService.upgradeToPro()
    }

    func downgradeToFree() {
        subscriptionService.downgradeToFree()
    }
}
