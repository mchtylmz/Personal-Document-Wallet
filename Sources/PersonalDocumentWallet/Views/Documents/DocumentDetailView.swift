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
                heroCard(for: document)
                metricGrid(for: document)

                VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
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
                }

                actionPlaceholders
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Document")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func heroCard(for document: WalletDocument) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: document.category.systemImage)
                    .font(.title2.weight(.bold))
                    .foregroundStyle(document.status.color)
                    .frame(width: 58, height: 58)
                    .background(document.status.color.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                    HStack(spacing: AppTheme.Spacing.small) {
                        Text(document.category.rawValue)
                            .font(.caption.weight(.black))
                            .foregroundStyle(document.status.color)
                            .textCase(.uppercase)

                        StatusBadge(status: document.status)
                    }

                    Text(document.title)
                        .font(.largeTitle.bold())
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 0)
            }

            HStack(spacing: AppTheme.Spacing.small) {
                DetailInfoChip(title: document.expirationText, systemImage: "calendar", tint: AppTheme.ColorToken.primary)
                DetailInfoChip(title: document.remainingText, systemImage: "clock.fill", tint: document.status.color)
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(
            LinearGradient(
                colors: [
                    AppTheme.ColorToken.cardBackground,
                    document.status.color.opacity(0.08)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(document.status.color.opacity(0.18), lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 16, y: 10)
    }

    private func metricGrid(for document: WalletDocument) -> some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            DetailMetricCard(
                title: "Remaining",
                value: "\(max(document.daysRemaining, 0))",
                subtitle: document.daysRemaining < 0 ? "expired" : "days",
                systemImage: "hourglass",
                tint: document.status.color
            )

            DetailMetricCard(
                title: "Category",
                value: document.category.rawValue,
                subtitle: "group",
                systemImage: document.category.systemImage,
                tint: AppTheme.ColorToken.primary
            )
        }
    }

    private var actionPlaceholders: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            Text("Actions")
                .font(.headline.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)

            HStack(spacing: AppTheme.Spacing.medium) {
                DetailActionButton(
                    title: "Edit",
                    systemImage: "pencil",
                    tint: AppTheme.ColorToken.primary
                ) { }

                DetailActionButton(
                    title: "Delete",
                    systemImage: "trash",
                    tint: AppTheme.ColorToken.danger
                ) { }
            }
        }
    }
}

private struct DetailInfoChip: View {
    let title: String
    let systemImage: String
    let tint: Color

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.caption.weight(.bold))
            .foregroundStyle(tint)
            .lineLimit(1)
            .minimumScaleFactor(0.78)
            .padding(.horizontal, AppTheme.Spacing.medium)
            .padding(.vertical, AppTheme.Spacing.small)
            .background(tint.opacity(0.1))
            .clipShape(Capsule())
    }
}

private struct DetailMetricCard: View {
    let title: String
    let value: String
    let subtitle: String
    let systemImage: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            Image(systemName: systemImage)
                .font(.headline.weight(.bold))
                .foregroundStyle(tint)
                .frame(width: 38, height: 38)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text(value)
                    .font(value.count > 8 ? .headline.bold() : .title2.bold())
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)

                Text(subtitle)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .textCase(.uppercase)
            }

            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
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

private struct DetailActionButton: View {
    let title: String
    let systemImage: String
    let tint: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(title, systemImage: systemImage)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(tint)
                .frame(maxWidth: .infinity)
                .padding(AppTheme.Spacing.large)
                .background(tint.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                        .stroke(tint.opacity(0.18), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        DocumentDetailView(documentID: UUID())
            .environment(MockSubscriptionService())
            .modelContainer(for: WalletDocument.self, inMemory: true)
    }
}
