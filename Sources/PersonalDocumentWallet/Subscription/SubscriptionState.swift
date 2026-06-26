import Foundation

struct SubscriptionState: Equatable {
    var plan: MembershipPlan
    var documentCount: Int
    var freeDocumentLimit: Int

    var isPro: Bool {
        plan == .pro
    }

    var remainingFreeDocuments: Int {
        max(freeDocumentLimit - documentCount, 0)
    }

    var limitText: String {
        if isPro {
            return "Unlimited documents in mock Pro mode"
        }

        return "\(documentCount)/\(freeDocumentLimit) Free documents used"
    }

    func canAccess(_ feature: PlanFeature) -> Bool {
        switch feature.minimumPlan {
        case .free:
            true
        case .pro:
            isPro
        }
    }

    func canAddDocument() -> Bool {
        isPro || documentCount < freeDocumentLimit
    }

    static let freeDemo = SubscriptionState(
        plan: .free,
        documentCount: 4,
        freeDocumentLimit: 5
    )
}
