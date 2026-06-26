import Foundation

struct MockAuthService: MockAuthServicing {
    func login(email: String, password: String) async throws -> AuthResult {
        let normalizedEmail = AuthValidation.normalizedEmail(email)

        guard AuthValidation.isValidEmail(normalizedEmail) else {
            throw AuthError.invalidEmail
        }

        guard AuthValidation.isValidPassword(password) else {
            throw AuthError.passwordTooShort
        }

        let user = normalizedEmail == MockUser.demo.email
            ? MockUser.demo
            : MockUser(id: UUID(), fullName: "Demo User", email: normalizedEmail)

        return AuthResult(user: user, message: "Mock login successful.")
    }

    func register(fullName: String, email: String, password: String, confirmPassword: String) async throws -> AuthResult {
        let name = AuthValidation.trimmedName(fullName)
        let normalizedEmail = AuthValidation.normalizedEmail(email)

        guard !name.isEmpty else {
            throw AuthError.missingFullName
        }

        guard AuthValidation.isValidEmail(normalizedEmail) else {
            throw AuthError.invalidEmail
        }

        guard AuthValidation.isValidPassword(password) else {
            throw AuthError.passwordTooShort
        }

        guard password == confirmPassword else {
            throw AuthError.passwordsDoNotMatch
        }

        let user = MockUser(id: UUID(), fullName: name, email: normalizedEmail)
        return AuthResult(user: user, message: "Mock Free account created.")
    }

    func forgotPassword(email: String) async throws -> String {
        let normalizedEmail = AuthValidation.normalizedEmail(email)

        guard AuthValidation.isValidEmail(normalizedEmail) else {
            throw AuthError.invalidEmail
        }

        return "Reset link sent to \(normalizedEmail)."
    }
}

