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

    var hasUrgentDocuments: Bool {
        urgentCount > 0
    }
}
