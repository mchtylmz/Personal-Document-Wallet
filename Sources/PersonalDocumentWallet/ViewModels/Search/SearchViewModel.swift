import Foundation

struct SearchViewModel {
    let documents: [WalletDocument]
    let query: String
    var selectedCategory: DocumentCategory?

    var results: [WalletDocument] {
        let normalizedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        guard normalizedQuery.isEmpty == false || selectedCategory != nil else {
            return []
        }

        return documents
            .filter { document in
                let matchesQuery = normalizedQuery.isEmpty
                    || document.title.lowercased().contains(normalizedQuery)
                    || document.category.rawValue.lowercased().contains(normalizedQuery)
                    || document.documentDescription.lowercased().contains(normalizedQuery)
                    || document.secureNote.lowercased().contains(normalizedQuery)

                let matchesCategory = selectedCategory == nil || document.category == selectedCategory

                return matchesQuery && matchesCategory
            }
            .sorted { $0.expirationDate < $1.expirationDate }
    }

    var hasQuery: Bool {
        query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false
    }

    var isFiltering: Bool {
        hasQuery || selectedCategory != nil
    }

    var suggestedDocuments: [WalletDocument] {
        documents
            .filter { $0.status == .expired || $0.status == .expiringSoon }
            .sorted { $0.expirationDate < $1.expirationDate }
            .prefix(4)
            .map { $0 }
    }

    var categoryCount: Int {
        Set(documents.map(\.categoryRawValue)).count
    }
}
