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
            "Home"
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
            "house"
        case .documents:
            "doc.text"
        case .expiring:
            "clock"
        case .categories:
            "square.grid.2x2"
        case .profile:
            "person"
        }
    }
}
