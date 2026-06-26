import Foundation

@MainActor
@Observable
final class ForgotPasswordViewModel {
    var email = ""
    private(set) var errorMessage: String?
    private(set) var successMessage: String?
    private(set) var isSubmitting = false

    private let authService: MockAuthServicing

    init(authService: MockAuthServicing = MockAuthService()) {
        self.authService = authService
    }

    func sendResetLink() async {
        isSubmitting = true
        errorMessage = nil
        successMessage = nil
        defer { isSubmitting = false }

        do {
            successMessage = try await authService.forgotPassword(email: email)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

