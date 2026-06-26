import Foundation

enum PlanFeature: String, CaseIterable, Identifiable {
    case documentLimit
    case basicReminders
    case secureNotes
    case attachments
    case advancedSearch
    case prioritySecurity
    case cloudSyncPreparation

    var id: String { rawValue }

    var title: String {
        switch self {
        case .documentLimit:
            "More documents"
        case .basicReminders:
            "Basic reminders"
        case .secureNotes:
            "Secure notes"
        case .attachments:
            "Photo and PDF attachments"
        case .advancedSearch:
            "Advanced search"
        case .prioritySecurity:
            "Priority security options"
        case .cloudSyncPreparation:
            "Cloud backup readiness"
        }
    }

    var summary: String {
        switch self {
        case .documentLimit:
            "Free starts with a small local document limit; Pro can later expand or remove it."
        case .basicReminders:
            "Free can use simple local reminders for important expiry dates."
        case .secureNotes:
            "Sensitive document notes are planned as a Pro candidate feature."
        case .attachments:
            "Photos and PDFs are planned behind the Pro decision gate."
        case .advancedSearch:
            "Filtering by multiple fields is planned as a Pro candidate feature."
        case .prioritySecurity:
            "Extra lock and privacy controls may become Pro capabilities."
        case .cloudSyncPreparation:
            "Future sync and backup readiness belongs to the Pro planning track."
        }
    }

    var minimumPlan: MembershipPlan {
        switch self {
        case .documentLimit, .basicReminders:
            .free
        case .secureNotes, .attachments, .advancedSearch, .prioritySecurity, .cloudSyncPreparation:
            .pro
        }
    }
}
