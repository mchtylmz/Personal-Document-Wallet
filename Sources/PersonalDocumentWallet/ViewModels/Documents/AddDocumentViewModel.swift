import Foundation

@MainActor
@Observable
final class AddDocumentViewModel {
    var title = ""
    var selectedCategory: DocumentCategory?
    var expirationDate = Calendar.current.date(byAdding: .day, value: 30, to: Date()) ?? Date()
    var documentDescription = ""
    var secureNote = ""
    var reminderPreference: ReminderPreference = .sevenDays
    var hasAttachmentPlaceholder = false
    private(set) var errorMessage: String?
    private(set) var successMessage: String?

    var isPastDate: Bool {
        Calendar.current.startOfDay(for: expirationDate) < Calendar.current.startOfDay(for: Date())
    }

    var canSaveRequiredFields: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && selectedCategory != nil
    }

    func validate(canAddDocument: Bool) -> Bool {
        errorMessage = nil
        successMessage = nil

        guard canAddDocument else {
            errorMessage = "Free document limit reached. Upgrade to mock Pro to add more documents."
            return false
        }

        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            errorMessage = "Document name is required."
            return false
        }

        guard selectedCategory != nil else {
            errorMessage = "Category is required."
            return false
        }

        guard !isPastDate else {
            errorMessage = "Expiration date cannot be in the past."
            return false
        }

        return true
    }

    func makeDocument() -> WalletDocument? {
        guard let selectedCategory else {
            return nil
        }

        return WalletDocument(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            category: selectedCategory,
            expirationDate: expirationDate,
            documentDescription: documentDescription.trimmingCharacters(in: .whitespacesAndNewlines),
            secureNote: secureNote.trimmingCharacters(in: .whitespacesAndNewlines),
            reminderPreference: reminderPreference,
            hasAttachmentPlaceholder: hasAttachmentPlaceholder
        )
    }

    func markSaved() {
        successMessage = "Document saved locally."
    }
}
