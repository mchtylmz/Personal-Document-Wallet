import Foundation
import SwiftData

@Model
final class WalletDocument {
    @Attribute(.unique) var id: UUID
    var title: String
    var categoryRawValue: String
    var expirationDate: Date
    var documentDescription: String
    var secureNote: String
    var reminderPreferenceRawValue: String
    var hasAttachmentPlaceholder: Bool
    var createdAt: Date
    var updatedAt: Date

    var category: DocumentCategory {
        get { DocumentCategory(rawValue: categoryRawValue) ?? .other }
        set { categoryRawValue = newValue.rawValue }
    }

    var reminderPreference: ReminderPreference {
        get { ReminderPreference(rawValue: reminderPreferenceRawValue) ?? .none }
        set { reminderPreferenceRawValue = newValue.rawValue }
    }

    var daysRemaining: Int {
        let calendar = Calendar.current
        let startOfToday = calendar.startOfDay(for: Date())
        let expirationDay = calendar.startOfDay(for: expirationDate)
        return calendar.dateComponents([.day], from: startOfToday, to: expirationDay).day ?? 0
    }

    var status: DocumentStatus {
        if daysRemaining < 0 {
            return .expired
        }

        if daysRemaining <= 30 {
            return .expiringSoon
        }

        return .valid
    }

    var expirationText: String {
        "Expires on \(Self.displayDateFormatter.string(from: expirationDate))"
    }

    var remainingText: String {
        if daysRemaining < 0 {
            return "Expired \(abs(daysRemaining)) days ago"
        }

        if daysRemaining == 0 {
            return "Expires today"
        }

        return "\(daysRemaining) days remaining"
    }

    init(
        id: UUID = UUID(),
        title: String,
        category: DocumentCategory,
        expirationDate: Date,
        documentDescription: String = "",
        secureNote: String = "",
        reminderPreference: ReminderPreference = .sevenDays,
        hasAttachmentPlaceholder: Bool = false,
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.categoryRawValue = category.rawValue
        self.expirationDate = expirationDate
        self.documentDescription = documentDescription
        self.secureNote = secureNote
        self.reminderPreferenceRawValue = reminderPreference.rawValue
        self.hasAttachmentPlaceholder = hasAttachmentPlaceholder
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }

    private static let displayDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter
    }()
}
