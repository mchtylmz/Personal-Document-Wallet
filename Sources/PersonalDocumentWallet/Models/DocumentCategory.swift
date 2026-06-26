import Foundation

enum DocumentCategory: String, CaseIterable, Identifiable, Codable {
    case passport = "Passport"
    case visa = "Visa"
    case insurance = "Insurance"
    case warranty = "Warranty"
    case subscription = "Subscription"
    case invoice = "Invoice"
    case contract = "Contract"
    case other = "Other"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .passport:
            "airplane.departure"
        case .visa:
            "person.text.rectangle"
        case .insurance:
            "shield.lefthalf.filled"
        case .warranty:
            "checkmark.seal"
        case .subscription:
            "repeat"
        case .invoice:
            "doc.text"
        case .contract:
            "doc.plaintext"
        case .other:
            "folder"
        }
    }
}
