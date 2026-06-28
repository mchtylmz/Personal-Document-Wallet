import SwiftData
import SwiftUI

struct ExpiringSoonView: View {
    @Environment(RouterPath.self) private var router
    @Query(sort: \WalletDocument.expirationDate) private var documents: [WalletDocument]

    private var viewModel: ExpiringSoonViewModel {
        ExpiringSoonViewModel(documents: documents)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                priorityHero
                riskMetrics
                prioritySections
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Expiring")
    }

    private var priorityHero: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: viewModel.hasUrgentDocuments ? "bell.badge.fill" : "checkmark.seal.fill")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(viewModel.highestPriorityColor.color)
                    .frame(width: 56, height: 56)
                    .background(viewModel.highestPriorityColor.color.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                    Text("Priority review")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.primary)

                    Text(viewModel.highestPriorityTitle)
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 0)
            }

            HStack(spacing: AppTheme.Spacing.small) {
                ExpiringHeroChip(
                    title: "\(viewModel.urgentCount) need attention",
                    systemImage: "doc.text.fill",
                    tint: viewModel.highestPriorityColor.color
                )

                ExpiringHeroChip(
                    title: "Local reminders",
                    systemImage: "bell.fill",
                    tint: AppTheme.ColorToken.primary
                )
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(
            LinearGradient(
                colors: [
                    AppTheme.ColorToken.cardBackground,
                    viewModel.highestPriorityColor.color.opacity(0.08)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(viewModel.highestPriorityColor.color.opacity(0.16), lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 16, y: 10)
    }

    private var riskMetrics: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            ExpiringMetricCard(
                title: "Expired",
                value: "\(viewModel.expiredDocuments.count)",
                systemImage: "exclamationmark.triangle.fill",
                tint: AppTheme.ColorToken.danger
            )

            ExpiringMetricCard(
                title: "7 days",
                value: "\(viewModel.sevenDayDocuments.count)",
                systemImage: "bell.badge.fill",
                tint: AppTheme.ColorToken.warning
            )

            ExpiringMetricCard(
                title: "30 days",
                value: "\(viewModel.thirtyDayDocuments.count)",
                systemImage: "calendar.badge.clock",
                tint: AppTheme.ColorToken.primary
            )
        }
    }

    private var prioritySections: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
            ExpiringSectionView(
                title: "Expired",
                subtitle: "Documents already past their validity date.",
                systemImage: "exclamationmark.triangle.fill",
                tint: AppTheme.ColorToken.danger,
                documents: viewModel.expiredDocuments,
                emptyTitle: "No expired documents",
                emptyMessage: "Expired documents will appear here first.",
                onSelect: openDetail
            )

            ExpiringSectionView(
                title: "Due in 7 days",
                subtitle: "Highest-priority renewals for the next week.",
                systemImage: "bell.badge.fill",
                tint: AppTheme.ColorToken.warning,
                documents: viewModel.sevenDayDocuments,
                emptyTitle: "Nothing due this week",
                emptyMessage: "Very urgent documents will be grouped here.",
                onSelect: openDetail
            )

            ExpiringSectionView(
                title: "Due in 30 days",
                subtitle: "Upcoming renewals that still have some planning time.",
                systemImage: "calendar.badge.clock",
                tint: AppTheme.ColorToken.primary,
                documents: viewModel.thirtyDayDocuments,
                emptyTitle: "Nothing due in 30 days",
                emptyMessage: "Documents expiring in 8 to 30 days will appear here.",
                onSelect: openDetail
            )
        }
    }

    private func openDetail(_ document: WalletDocument) {
        router.navigate(to: .documentDetail(document.id))
    }
}

private struct ExpiringHeroChip: View {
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

private struct ExpiringMetricCard: View {
    let title: String
    let value: String
    let systemImage: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
            Image(systemName: systemImage)
                .font(.caption.weight(.bold))
                .foregroundStyle(tint)
                .frame(width: 32, height: 32)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            Text(value)
                .font(.title2.bold())
                .foregroundStyle(.primary)

            Text(title)
                .font(.caption2.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .textCase(.uppercase)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppTheme.Spacing.medium)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(tint.opacity(0.16), lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 7, y: 4)
    }
}

#Preview {
    NavigationStack {
        ExpiringSoonView()
            .environment(RouterPath())
            .modelContainer(for: WalletDocument.self, inMemory: true)
    }
}
