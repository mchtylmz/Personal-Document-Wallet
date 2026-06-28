import Foundation

struct ExpiringSoonViewModel {
    let documents: [WalletDocument]

    var expiredDocuments: [WalletDocument] {
        documents
            .filter { $0.daysRemaining < 0 }
            .sorted { $0.expirationDate < $1.expirationDate }
    }

    var sevenDayDocuments: [WalletDocument] {
        documents
            .filter { 0...7 ~= $0.daysRemaining }
            .sorted { $0.expirationDate < $1.expirationDate }
    }

    var thirtyDayDocuments: [WalletDocument] {
        documents
            .filter { 8...30 ~= $0.daysRemaining }
            .sorted { $0.expirationDate < $1.expirationDate }
    }

    var urgentCount: Int {
        expiredDocuments.count + sevenDayDocuments.count + thirtyDayDocuments.count
    }

    var highestPriorityTitle: String {
        if expiredDocuments.isEmpty == false {
            return "Expired documents need review first."
        }

        if sevenDayDocuments.isEmpty == false {
            return "Renewals this week need attention."
        }

        if thirtyDayDocuments.isEmpty == false {
            return "Upcoming renewals are on the radar."
        }

        return "Everything looks calm."
    }

    var highestPriorityColor: DocumentStatus {
        if expiredDocuments.isEmpty == false {
            return .expired
        }

        if sevenDayDocuments.isEmpty == false || thirtyDayDocuments.isEmpty == false {
            return .expiringSoon
        }

        return .valid
    }

    var hasUrgentDocuments: Bool {
        urgentCount > 0
    }
}
