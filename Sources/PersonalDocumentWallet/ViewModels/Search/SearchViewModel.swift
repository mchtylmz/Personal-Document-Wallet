import Foundation

struct SearchViewModel {
    let documents: [WalletDocument]
    let query: String

    var results: [WalletDocument] {
        let normalizedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        guard normalizedQuery.isEmpty == false else {
            return []
        }

        return documents
            .filter { document in
                document.title.lowercased().contains(normalizedQuery)
                    || document.category.rawValue.lowercased().contains(normalizedQuery)
                    || document.documentDescription.lowercased().contains(normalizedQuery)
                    || document.secureNote.lowercased().contains(normalizedQuery)
            }
            .sorted { $0.expirationDate < $1.expirationDate }
    }

    var hasQuery: Bool {
        query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false
    }
}
