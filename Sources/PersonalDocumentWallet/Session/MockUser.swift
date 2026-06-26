import Foundation

struct MockUser: Equatable, Identifiable {
    let id: UUID
    var fullName: String
    var email: String

    static let demo = MockUser(
        id: UUID(uuidString: "11111111-1111-1111-1111-111111111111") ?? UUID(),
        fullName: "Demo User",
        email: "demo@example.com"
    )
}

