import SwiftUI

enum AppTheme {
    enum ColorToken {
        // Keep color choices centralized so a future theme switch can replace tokens without rewriting screens.
        static let primary = Color(red: 0.08, green: 0.32, blue: 0.68)
        static let primarySoft = Color(red: 0.90, green: 0.96, blue: 1.0)
        static let secondaryText = Color.secondary
        static let cardBackground = Color.white
        static let screenBackground = Color(red: 0.96, green: 0.985, blue: 1.0)
        static let border = Color(red: 0.72, green: 0.82, blue: 0.93).opacity(0.7)
        static let warning = Color(red: 0.92, green: 0.58, blue: 0.11)
        static let danger = Color(red: 0.78, green: 0.22, blue: 0.25)
        static let success = Color(red: 0.13, green: 0.62, blue: 0.42)
        static let pro = Color(red: 0.42, green: 0.36, blue: 0.82)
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
        static let cardColor = Color(red: 0.08, green: 0.18, blue: 0.34).opacity(0.08)
        static let cardRadius: CGFloat = 12
        static let cardY: CGFloat = 6
    }
}
