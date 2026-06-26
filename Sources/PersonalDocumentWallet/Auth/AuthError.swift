import Foundation

enum AuthError: LocalizedError, Equatable {
    case invalidEmail
    case passwordTooShort
    case missingFullName
    case passwordsDoNotMatch

    var errorDescription: String? {
        switch self {
        case .invalidEmail:
            "Enter a valid email address."
        case .passwordTooShort:
            "Password must be at least 6 characters."
        case .missingFullName:
            "Enter your full name."
        case .passwordsDoNotMatch:
            "Passwords do not match."
        }
    }
}

