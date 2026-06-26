import Foundation

enum MockDocumentRepository {
    static func makeDemoDocuments(referenceDate: Date = Date()) -> [WalletDocument] {
        let calendar = Calendar.current

        func dateByAdding(days: Int) -> Date {
            calendar.date(byAdding: .day, value: days, to: referenceDate) ?? referenceDate
        }

        return [
            WalletDocument(
                id: UUID(uuidString: "22222222-2222-2222-2222-222222222201") ?? UUID(),
                title: "Example Passport",
                category: .passport,
                expirationDate: dateByAdding(days: 420),
                documentDescription: "Primary travel document for international trips.",
                secureNote: "Keep renewal appointment notes here in Pro mode.",
                reminderPreference: .thirtyDays,
                hasAttachmentPlaceholder: true,
                createdAt: dateByAdding(days: -42),
                updatedAt: dateByAdding(days: -6)
            ),
            WalletDocument(
                id: UUID(uuidString: "22222222-2222-2222-2222-222222222202") ?? UUID(),
                title: "Example Visa",
                category: .visa,
                expirationDate: dateByAdding(days: 58),
                documentDescription: "Tourist visa validity tracking sample.",
                secureNote: "Consulate reference number placeholder.",
                reminderPreference: .fifteenDays,
                hasAttachmentPlaceholder: true,
                createdAt: dateByAdding(days: -38),
                updatedAt: dateByAdding(days: -8)
            ),
            WalletDocument(
                id: UUID(uuidString: "22222222-2222-2222-2222-222222222203") ?? UUID(),
                title: "Vehicle Insurance",
                category: .insurance,
                expirationDate: dateByAdding(days: 24),
                documentDescription: "Annual vehicle insurance policy.",
                secureNote: "Policy renewal quote can be tracked here.",
                reminderPreference: .sevenDays,
                createdAt: dateByAdding(days: -25),
                updatedAt: dateByAdding(days: -2)
            ),
            WalletDocument(
                id: UUID(uuidString: "22222222-2222-2222-2222-222222222204") ?? UUID(),
                title: "Laptop Warranty",
                category: .warranty,
                expirationDate: dateByAdding(days: 185),
                documentDescription: "Warranty deadline for repair and replacement rights.",
                reminderPreference: .thirtyDays,
                createdAt: dateByAdding(days: -20),
                updatedAt: dateByAdding(days: -4)
            ),
            WalletDocument(
                id: UUID(uuidString: "22222222-2222-2222-2222-222222222205") ?? UUID(),
                title: "Cloud Storage Subscription",
                category: .subscription,
                expirationDate: dateByAdding(days: 12),
                documentDescription: "Subscription renewal and cancellation deadline.",
                secureNote: "Mock renewal price note.",
                reminderPreference: .sevenDays,
                createdAt: dateByAdding(days: -12),
                updatedAt: dateByAdding(days: -1)
            ),
            WalletDocument(
                id: UUID(uuidString: "22222222-2222-2222-2222-222222222206") ?? UUID(),
                title: "Upcoming Residence Document",
                category: .contract,
                expirationDate: dateByAdding(days: 5),
                documentDescription: "Example expiring-soon document for dashboard alerts.",
                secureNote: "Sensitive follow-up note placeholder.",
                reminderPreference: .sevenDays,
                hasAttachmentPlaceholder: true,
                createdAt: dateByAdding(days: -10),
                updatedAt: dateByAdding(days: -1)
            )
        ]
    }
}
