import Foundation

struct CategoriesViewModel {
    let documents: [WalletDocument]
    let selectedCategory: DocumentCategory

    var selectedDocuments: [WalletDocument] {
        documents
            .filter { $0.category == selectedCategory }
            .sorted { $0.expirationDate < $1.expirationDate }
    }

    func documentCount(for category: DocumentCategory) -> Int {
        documents.filter { $0.category == category }.count
    }

    func urgentCount(for category: DocumentCategory) -> Int {
        documents.filter { $0.category == category && ($0.status == .expiringSoon || $0.status == .expired) }.count
    }
}
