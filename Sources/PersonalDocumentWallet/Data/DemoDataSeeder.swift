import Foundation
import SwiftData

enum DemoDataSeeder {
    @MainActor
    static func seedIfNeeded(in context: ModelContext) {
        let descriptor = FetchDescriptor<WalletDocument>()
        let existingCount = (try? context.fetchCount(descriptor)) ?? 0

        guard existingCount == 0 else {
            return
        }

        for document in MockDocumentRepository.makeDemoDocuments() {
            context.insert(document)
        }

        try? context.save()
    }
}
