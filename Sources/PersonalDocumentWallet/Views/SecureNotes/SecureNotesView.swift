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
                vaultHero
                SecurityDisclaimerView()

                if subscriptionService.state.isPro {
                    proContent
                } else {
                    SecureNoteLockView(
                        noteCount: viewModel.noteCount,
                        documentCount: viewModel.documentCount
                    ) {
                        subscriptionService.upgradeToPro()
                    }
                }
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Secure Notes")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var vaultHero: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: subscriptionService.state.isPro ? "lock.open.fill" : "lock.fill")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(subscriptionService.state.isPro ? AppTheme.ColorToken.success : AppTheme.ColorToken.pro)
                    .frame(width: 58, height: 58)
                    .background((subscriptionService.state.isPro ? AppTheme.ColorToken.success : AppTheme.ColorToken.pro).opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                    HStack(spacing: AppTheme.Spacing.small) {
                        Text("Secure vault")
                            .font(.largeTitle.bold())
                            .foregroundStyle(.primary)

                        PlanBadge(plan: .pro)
                    }

                    Text(subscriptionService.state.isPro ? "Review sensitive document notes in one focused place." : "Unlock a calmer, safer place for sensitive document notes.")
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 0)
            }

            HStack(spacing: AppTheme.Spacing.small) {
                SecureVaultChip(title: "\(viewModel.noteCount) notes", systemImage: "note.text", tint: AppTheme.ColorToken.primary)
                SecureVaultChip(title: subscriptionService.state.isPro ? "Pro active" : "Locked", systemImage: subscriptionService.state.isPro ? "checkmark.seal.fill" : "lock.fill", tint: subscriptionService.state.isPro ? AppTheme.ColorToken.success : AppTheme.ColorToken.pro)
                SecureVaultChip(title: "PIN planned", systemImage: "faceid", tint: AppTheme.ColorToken.warning)
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(
            LinearGradient(
                colors: [
                    AppTheme.ColorToken.cardBackground,
                    AppTheme.ColorToken.pro.opacity(0.1),
                    AppTheme.ColorToken.primarySoft.opacity(0.36)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(AppTheme.ColorToken.pro.opacity(0.18), lineWidth: 1)
        )
        .shadow(color: AppTheme.ColorToken.pro.opacity(0.1), radius: 20, y: 12)
    }

    private var proContent: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
            proSummary

            VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                sectionHeader(title: "Protected notes", systemImage: "lock.doc.fill")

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

    private var proSummary: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            SecureMetricCard(
                title: "Notes",
                value: "\(viewModel.noteCount)",
                systemImage: "note.text",
                tint: AppTheme.ColorToken.primary
            )

            SecureMetricCard(
                title: "Protected",
                value: subscriptionService.state.isPro ? "On" : "Off",
                systemImage: "shield.lefthalf.filled",
                tint: AppTheme.ColorToken.success
            )
        }
    }

    private func sectionHeader(title: String, systemImage: String) -> some View {
        HStack(spacing: AppTheme.Spacing.small) {
            Image(systemName: systemImage)
                .foregroundStyle(AppTheme.ColorToken.primary)

            Text(title)
                .font(.headline.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)

            Spacer()
        }
    }
}

private struct SecureVaultChip: View {
    let title: String
    let systemImage: String
    let tint: Color

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.caption.weight(.bold))
            .foregroundStyle(tint)
            .lineLimit(1)
            .minimumScaleFactor(0.82)
            .padding(.horizontal, AppTheme.Spacing.medium)
            .padding(.vertical, AppTheme.Spacing.small)
            .background(tint.opacity(0.1))
            .clipShape(Capsule())
    }
}

private struct SecureMetricCard: View {
    let title: String
    let value: String
    let systemImage: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
            Image(systemName: systemImage)
                .font(.headline.weight(.bold))
                .foregroundStyle(tint)
                .frame(width: 38, height: 38)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            Text(value)
                .font(.title2.bold())
                .foregroundStyle(.primary)

            Text(title)
                .font(.caption.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .textCase(.uppercase)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(tint.opacity(0.16), lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 8, y: 4)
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
