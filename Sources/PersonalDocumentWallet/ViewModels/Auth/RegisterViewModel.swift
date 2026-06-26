import Foundation

@MainActor
@Observable
final class RegisterViewModel {
    var fullName = ""
    var email = ""
    var password = ""
    var confirmPassword = ""
    private(set) var errorMessage: String?
    private(set) var successMessage: String?
    private(set) var isSubmitting = false

    private let authService: MockAuthServicing
    private let session: MockUserSession

    init(authService: MockAuthServicing = MockAuthService(), session: MockUserSession) {
        self.authService = authService
        self.session = session
    }

    func register() async {
        isSubmitting = true
        errorMessage = nil
        successMessage = nil
        defer { isSubmitting = false }

        do {
            let result = try await authService.register(
                fullName: fullName,
                email: email,
                password: password,
                confirmPassword: confirmPassword
            )
            session.signIn(as: result.user)
            successMessage = result.message
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

