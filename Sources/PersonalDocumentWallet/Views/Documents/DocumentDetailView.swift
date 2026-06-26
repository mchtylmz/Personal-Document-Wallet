import SwiftData
import SwiftUI

struct DocumentDetailView: View {
    let documentID: UUID
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Query private var documents: [WalletDocument]

    private var document: WalletDocument? {
        documents.first { $0.id == documentID }
    }

    var body: some View {
        Group {
            if let document {
                detailContent(for: document)
            } else {
                PlaceholderFeatureView(
                    title: "Document not found",
                    systemImage: "doc.badge.questionmark",
                    message: "The selected document could not be found in the local SwiftData store."
                )
            }
        }
    }

    private func detailContent(for document: WalletDocument) -> some View {
        let viewModel = DocumentDetailViewModel(document: document)

        return ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                header(for: document)

                DocumentDetailSection(
                    title: "Description",
                    systemImage: "text.alignleft",
                    content: viewModel.descriptionText
                )

                DocumentDetailSection(
                    title: "Secure note",
                    systemImage: subscriptionService.state.isPro ? "lock.open.fill" : "lock.fill",
                    content: subscriptionService.state.isPro ? viewModel.secureNoteText : "Secure notes are locked for Free users in the mock subscription model.",
                    badgeText: subscriptionService.state.isPro ? "Pro" : "Locked",
                    isLocked: !subscriptionService.state.isPro
                )

                DocumentDetailSection(
                    title: "Attachment",
                    systemImage: "paperclip",
                    content: subscriptionService.state.isPro ? viewModel.attachmentText : "Photo and PDF attachments are planned as a Pro candidate feature.",
                    badgeText: subscriptionService.state.isPro ? "Placeholder" : "Pro",
                    isLocked: !subscriptionService.state.isPro
                )

                DocumentDetailSection(
                    title: "Reminder",
                    systemImage: "bell.badge.fill",
                    content: viewModel.reminderText
                )

                actionPlaceholders
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Document")
    }

    private func header(for document: WalletDocument) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: document.category.systemImage)
                    .font(.title)
                    .foregroundStyle(document.status.color)
                    .frame(width: 56, height: 56)
                    .background(document.status.color.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                    Text(document.category.rawValue)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .textCase(.uppercase)

                    Text(document.title)
                        .font(.largeTitle.bold())
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()
            }

            HStack {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(document.expirationText)
                        .font(.headline)
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Text(document.remainingText)
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }

                Spacer()

                StatusBadge(status: document.status)
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(document.status.color.opacity(0.22), lineWidth: 1)
        )
    }

    private var actionPlaceholders: some View {
        VStack(spacing: AppTheme.Spacing.medium) {
            Button {
            } label: {
                Label("Edit placeholder", systemImage: "pencil")
            }
            .buttonStyle(.secondaryApp)

            Button(role: .destructive) {
            } label: {
                Label("Delete placeholder", systemImage: "trash")
            }
            .buttonStyle(.secondaryApp)
        }
    }
}
