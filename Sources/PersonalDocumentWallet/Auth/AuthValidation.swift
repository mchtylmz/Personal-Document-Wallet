import Foundation

enum AuthValidation {
    static func normalizedEmail(_ email: String) -> String {
        email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }

    static func trimmedName(_ name: String) -> String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    static func isValidEmail(_ email: String) -> Bool {
        let normalized = normalizedEmail(email)
        let pattern = #"^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$"#
        return normalized.range(of: pattern, options: [.regularExpression, .caseInsensitive]) != nil
    }

    static func isValidPassword(_ password: String) -> Bool {
        password.count >= 6
    }
}

