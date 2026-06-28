import Foundation

@MainActor
@Observable
final class SubscriptionViewModel {
    private let subscriptionService: MockSubscriptionService

    var selectedFeature: PlanFeature?

    var state: SubscriptionState {
        subscriptionService.state
    }

    var proPriceText: String {
        "$1"
    }

    var proPricePeriodText: String {
        "per month"
    }

    var planTitle: String {
        state.isPro ? "Pro plan active" : "Unlock Pro for $1"
    }

    var planSummary: String {
        if state.isPro {
            return "Mock Pro is enabled. StoreKit and real billing remain a future implementation."
        }

        return "Upgrade the local mock plan to preview secure notes, attachments, advanced search, and priority security for $1/month."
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
