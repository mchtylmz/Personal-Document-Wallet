import Foundation

struct SecureNotesViewModel {
    let documents: [WalletDocument]

    var notedDocuments: [WalletDocument] {
        documents
            .filter { $0.secureNote.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false }
            .sorted { $0.updatedAt > $1.updatedAt }
    }

    var noteCount: Int {
        notedDocuments.count
    }

    var documentCount: Int {
        documents.count
    }

    var latestNoteDocument: WalletDocument? {
        notedDocuments.first
    }
}
