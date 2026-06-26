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
                VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                    Text("\(viewModel.urgentCount) documents need attention across expired, 7-day, and 30-day windows.")
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                if viewModel.hasUrgentDocuments {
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
                        title: "Within 7 days",
                        subtitle: "Highest-priority renewals for the next week.",
                        systemImage: "bell.badge.fill",
                        tint: AppTheme.ColorToken.warning,
                        documents: viewModel.sevenDayDocuments,
                        emptyTitle: "Nothing within 7 days",
                        emptyMessage: "Very urgent documents will be grouped here.",
                        onSelect: openDetail
                    )

                    ExpiringSectionView(
                        title: "Within 30 days",
                        subtitle: "Upcoming renewals that still have some planning time.",
                        systemImage: "calendar.badge.clock",
                        tint: AppTheme.ColorToken.primary,
                        documents: viewModel.thirtyDayDocuments,
                        emptyTitle: "Nothing within 30 days",
                        emptyMessage: "Documents expiring in 8 to 30 days will appear here.",
                        onSelect: openDetail
                    )
                } else {
                    EmptyStateView(
                        systemImage: "checkmark.seal.fill",
                        title: "No urgent documents",
                        message: "Expired and upcoming document groups will appear here when a renewal date gets close."
                    )
                }
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Expiring")
    }

    private func openDetail(_ document: WalletDocument) {
        router.navigate(to: .documentDetail(document.id))
    }
}

#Preview {
    NavigationStack {
        ExpiringSoonView()
            .environment(RouterPath())
            .modelContainer(for: WalletDocument.self, inMemory: true)
    }
}
