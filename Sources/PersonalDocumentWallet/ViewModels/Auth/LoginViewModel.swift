import Foundation

@MainActor
@Observable
final class LoginViewModel {
    var email = "demo@example.com"
    var password = "password123"
    private(set) var errorMessage: String?
    private(set) var successMessage: String?
    private(set) var isSubmitting = false

    private let authService: MockAuthServicing
    private let session: MockUserSession

    init(authService: MockAuthServicing = MockAuthService(), session: MockUserSession) {
        self.authService = authService
        self.session = session
    }

    func login() async {
        isSubmitting = true
        errorMessage = nil
        successMessage = nil
        defer { isSubmitting = false }

        do {
            let result = try await authService.login(email: email, password: password)
            session.signIn(as: result.user)
            successMessage = result.message
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

