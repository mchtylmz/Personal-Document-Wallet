import Foundation

struct DocumentDetailViewModel {
    let document: WalletDocument

    var descriptionText: String {
        document.documentDescription.isEmpty ? "No description added yet." : document.documentDescription
    }

    var secureNoteText: String {
        document.secureNote.isEmpty ? "No secure note added yet." : document.secureNote
    }

    var attachmentText: String {
        document.hasAttachmentPlaceholder ? "Attachment placeholder enabled." : "No attachment placeholder."
    }

    var reminderText: String {
        document.reminderPreference.rawValue
    }
}
