import SwiftUI

enum AppearanceMode: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system:
            "System"
        case .light:
            "Light"
        case .dark:
            "Dark"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .system:
            nil
        case .light:
            .light
        case .dark:
            .dark
        }
    }
}

enum AccentColorOption: String, CaseIterable, Identifiable {
    case ocean
    case violet
    case emerald
    case coral

    var id: String { rawValue }

    var title: String {
        switch self {
        case .ocean:
            "Ocean"
        case .violet:
            "Violet"
        case .emerald:
            "Emerald"
        case .coral:
            "Coral"
        }
    }

    var color: Color {
        switch self {
        case .ocean:
            Color(red: 0.08, green: 0.32, blue: 0.68)
        case .violet:
            Color(red: 0.42, green: 0.36, blue: 0.82)
        case .emerald:
            Color(red: 0.13, green: 0.62, blue: 0.42)
        case .coral:
            Color(red: 0.82, green: 0.30, blue: 0.24)
        }
    }

    var softColor: Color {
        switch self {
        case .ocean:
            Color(red: 0.90, green: 0.96, blue: 1.0)
        case .violet:
            Color(red: 0.94, green: 0.92, blue: 1.0)
        case .emerald:
            Color(red: 0.90, green: 0.98, blue: 0.94)
        case .coral:
            Color(red: 1.0, green: 0.94, blue: 0.91)
        }
    }
}

enum FontSizeOption: String, CaseIterable, Identifiable {
    case standard
    case large
    case extraLarge

    var id: String { rawValue }

    var title: String {
        switch self {
        case .standard:
            "Standard"
        case .large:
            "Large"
        case .extraLarge:
            "Extra Large"
        }
    }

    var dynamicTypeSize: DynamicTypeSize {
        switch self {
        case .standard:
            .large
        case .large:
            .xLarge
        case .extraLarge:
            .xxLarge
        }
    }
}

@MainActor
@Observable
final class AppearanceSettings {
    private let defaults: UserDefaults
    private var userKey = "guest"

    var mode: AppearanceMode = .system {
        didSet { save(mode.rawValue, suffix: "mode") }
    }

    var accentColor: AccentColorOption = .ocean {
        didSet { save(accentColor.rawValue, suffix: "accent") }
    }

    var fontSize: FontSizeOption = .standard {
        didSet { save(fontSize.rawValue, suffix: "fontSize") }
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        load(for: nil)
    }

    var colorScheme: ColorScheme? {
        mode.colorScheme
    }

    var dynamicTypeSize: DynamicTypeSize {
        fontSize.dynamicTypeSize
    }

    func load(for email: String?) {
        userKey = sanitizedUserKey(email)
        mode = AppearanceMode(rawValue: defaults.string(forKey: key("mode")) ?? "") ?? .system
        accentColor = AccentColorOption(rawValue: defaults.string(forKey: key("accent")) ?? "") ?? .ocean
        fontSize = FontSizeOption(rawValue: defaults.string(forKey: key("fontSize")) ?? "") ?? .standard
        defaults.set(accentColor.rawValue, forKey: Self.currentAccentDefaultsKey)
    }

    private func save(_ value: String, suffix: String) {
        defaults.set(value, forKey: key(suffix))

        if suffix == "accent" {
            defaults.set(value, forKey: Self.currentAccentDefaultsKey)
        }
    }

    private func key(_ suffix: String) -> String {
        "appearance.\(userKey).\(suffix)"
    }

    private func sanitizedUserKey(_ email: String?) -> String {
        guard let email, !email.isEmpty else {
            return "guest"
        }

        return email.lowercased()
            .replacingOccurrences(of: "@", with: "_at_")
            .replacingOccurrences(of: ".", with: "_")
    }

    nonisolated static let currentAccentDefaultsKey = "appearance.currentAccent"
}
