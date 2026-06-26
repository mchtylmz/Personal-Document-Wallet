import Foundation

protocol MockAuthServicing {
    func login(email: String, password: String) async throws -> AuthResult
    func register(fullName: String, email: String, password: String, confirmPassword: String) async throws -> AuthResult
    func forgotPassword(email: String) async throws -> String
}

