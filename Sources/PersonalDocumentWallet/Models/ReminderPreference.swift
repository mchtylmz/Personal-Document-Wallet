import Foundation

enum ReminderPreference: String, CaseIterable, Identifiable, Codable {
    case none = "None"
    case sevenDays = "7 days before"
    case fifteenDays = "15 days before"
    case thirtyDays = "30 days before"

    var id: String { rawValue }

    var daysBeforeExpiry: Int? {
        switch self {
        case .none:
            nil
        case .sevenDays:
            7
        case .fifteenDays:
            15
        case .thirtyDays:
            30
        }
    }
}
