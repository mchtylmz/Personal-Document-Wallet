import SwiftData
import SwiftUI

struct SecureNotesView: View {
    @Environment(RouterPath.self) private var router
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Query(sort: \WalletDocument.updatedAt, order: .reverse) private var documents: [WalletDocument]

    private var viewModel: SecureNotesViewModel {
        SecureNotesViewModel(documents: documents)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                header
                SecurityDisclaimerView()

                if subscriptionService.state.isPro {
                    proContent
                } else {
                    SecureNoteLockView {
                        subscriptionService.upgradeToPro()
                    }
                }
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Secure Notes")
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(spacing: AppTheme.Spacing.small) {
                PlanBadge(plan: .pro)
            }

            Text("Review document notes in one place while the app stays honest about mock security and future PIN/biometric architecture.")
                .font(.body)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var proContent: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack {
                Text("Protected note cards")
                    .font(.title2.bold())
                    .foregroundStyle(AppTheme.ColorToken.primary)

                Spacer()

                Text("\(viewModel.noteCount)")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.success)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 5)
                    .background(AppTheme.ColorToken.success.opacity(0.12))
                    .clipShape(Capsule())
            }

            if viewModel.notedDocuments.isEmpty {
                EmptyStateView(
                    systemImage: "lock.doc",
                    title: "No secure notes",
                    message: "Documents with secure notes will appear here after they are added."
                )
            } else {
                ForEach(viewModel.notedDocuments) { document in
                    SecureNoteCard(document: document) {
                        router.navigate(to: .documentDetail(document.id))
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        SecureNotesView()
            .environment(RouterPath())
            .environment(MockSubscriptionService(state: .init(plan: .pro, documentCount: 3, freeDocumentLimit: 5)))
            .modelContainer(for: WalletDocument.self, inMemory: true)
    }
}
