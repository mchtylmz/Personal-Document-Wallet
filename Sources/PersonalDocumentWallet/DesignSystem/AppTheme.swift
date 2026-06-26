import SwiftUI

enum AppTheme {
    enum ColorToken {
        // Keep color choices centralized so a future theme switch can replace tokens without rewriting screens.
        static var primary: Color {
            AccentColorOption(rawValue: UserDefaults.standard.string(forKey: AppearanceSettings.currentAccentDefaultsKey) ?? "")?.color
                ?? AccentColorOption.ocean.color
        }

        static var primarySoft: Color {
            AccentColorOption(rawValue: UserDefaults.standard.string(forKey: AppearanceSettings.currentAccentDefaultsKey) ?? "")?.softColor
                ?? AccentColorOption.ocean.softColor
        }

        static let secondaryText = Color.secondary
        static let cardBackground = Color(uiColor: .secondarySystemBackground)
        static let screenBackground = Color(uiColor: .systemGroupedBackground)
        static let border = Color(uiColor: .separator).opacity(0.38)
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
