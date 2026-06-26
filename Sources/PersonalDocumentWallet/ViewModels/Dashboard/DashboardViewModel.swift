import Foundation

struct DashboardViewModel {
    let documents: [WalletDocument]
    let userName: String
    let plan: MembershipPlan
    let isPro: Bool

    var documentCount: Int {
        documents.count
    }

    var expiringSoonDocuments: [WalletDocument] {
        documents
            .filter { $0.status == .expiringSoon || $0.status == .expired }
            .sorted { $0.expirationDate < $1.expirationDate }
    }

    var expiringSoonCount: Int {
        expiringSoonDocuments.count
    }

    var recentDocuments: [WalletDocument] {
        documents
            .sorted { $0.createdAt > $1.createdAt }
            .prefix(3)
            .map { $0 }
    }

    var categorySummaries: [DashboardCategorySummary] {
        DocumentCategory.allCases
            .compactMap { category in
                let count = documents.filter { $0.category == category }.count
                return count > 0 ? DashboardCategorySummary(category: category, count: count) : nil
            }
            .prefix(4)
            .map { $0 }
    }

    var securitySummary: String {
        isPro
            ? "Pro security placeholders are visible. PIN and biometric lock will be wired in the security step."
            : "Local-first storage is active. PIN, biometric lock, and secure notes are planned as Pro-aware features."
    }
}

struct DashboardCategorySummary: Identifiable {
    let category: DocumentCategory
    let count: Int

    var id: DocumentCategory { category }
}
