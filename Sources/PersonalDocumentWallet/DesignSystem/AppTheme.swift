import SwiftUI

enum AppTheme {
    enum ColorToken {
        static let primary = Color(red: 0.05, green: 0.12, blue: 0.28)
        static let primarySoft = Color(red: 0.89, green: 0.93, blue: 0.99)
        static let secondaryText = Color.secondary
        static let cardBackground = Color(.secondarySystemGroupedBackground)
        static let screenBackground = Color(.systemGroupedBackground)
        static let border = Color(.separator).opacity(0.35)
        static let warning = Color(red: 0.86, green: 0.53, blue: 0.06)
        static let danger = Color(red: 0.78, green: 0.12, blue: 0.16)
        static let success = Color(red: 0.08, green: 0.52, blue: 0.29)
        static let pro = Color(red: 0.35, green: 0.25, blue: 0.86)
    }

    enum Spacing {
        static let xSmall: CGFloat = 4
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let xLarge: CGFloat = 24
    }

    enum Radius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
    }

    enum Shadow {
        static let cardColor = Color.black.opacity(0.08)
        static let cardRadius: CGFloat = 14
        static let cardY: CGFloat = 8
    }
}

