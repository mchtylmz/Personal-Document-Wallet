import SwiftUI

enum AppTab: String, CaseIterable, Identifiable {
    case dashboard
    case documents
    case expiring
    case categories
    case profile

    var id: String { rawValue }

    var title: String {
        switch self {
        case .dashboard:
            "Dashboard"
        case .documents:
            "Documents"
        case .expiring:
            "Expiring"
        case .categories:
            "Categories"
        case .profile:
            "Profile"
        }
    }

    var systemImage: String {
        switch self {
        case .dashboard:
            "house.fill"
        case .documents:
            "doc.text.fill"
        case .expiring:
            "clock.badge.exclamationmark.fill"
        case .categories:
            "square.grid.2x2.fill"
        case .profile:
            "person.crop.circle.fill"
        }
    }
}
