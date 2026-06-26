import Foundation

struct DocumentListViewModel {
    let documents: [WalletDocument]
    let selectedCategory: DocumentCategory?

    var filteredDocuments: [WalletDocument] {
        guard let selectedCategory else {
            return documents
        }

        return documents.filter { $0.category == selectedCategory }
    }

    var expiringCount: Int {
        documents.filter { $0.status == .expiringSoon }.count
    }

    var expiredCount: Int {
        documents.filter { $0.status == .expired }.count
    }
}
