import SwiftUI

struct SubscriptionView: View {
    @Environment(MockSubscriptionService.self) private var subscriptionService

    var body: some View {
        let viewModel = SubscriptionViewModel(subscriptionService: subscriptionService)

        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                header(viewModel)
                mockBillingNotice
                planCards(viewModel)
                proAdvantages(viewModel)
                featureMatrix(viewModel)
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Subscription")
    }

    private func header(_ viewModel: SubscriptionViewModel) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(spacing: AppTheme.Spacing.small) {
                PlanBadge(plan: viewModel.state.plan)

                Text("Mock subscription")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppTheme.ColorToken.pro)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(AppTheme.ColorToken.pro.opacity(0.12))
                    .clipShape(Capsule())
            }

            Text(viewModel.planTitle)
                .font(.largeTitle.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)
                .fixedSize(horizontal: false, vertical: true)

            Text(viewModel.planSummary)
                .font(.body)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)

            MockUpgradeButton(
                isPro: viewModel.state.isPro,
                upgradeAction: viewModel.upgradeToPro,
                downgradeAction: viewModel.downgradeToFree
            )
        }
    }

    private var mockBillingNotice: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: "creditcard.trianglebadge.exclamationmark")
                .font(.title3)
                .foregroundStyle(AppTheme.ColorToken.warning)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text("No real payment in this phase")
                    .font(.headline)
                    .foregroundStyle(AppTheme.ColorToken.primary)

                Text("StoreKit, App Store products, receipts, and backend subscription validation are future work. This screen only changes local mock state.")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer()
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.warning.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.warning.opacity(0.25), lineWidth: 1)
        )
    }

    private func planCards(_ viewModel: SubscriptionViewModel) -> some View {
        VStack(spacing: AppTheme.Spacing.large) {
            PlanComparisonCard(
                title: "Free",
                subtitle: viewModel.state.limitText,
                priceText: "$0",
                systemImage: "person.crop.circle",
                isHighlighted: false,
                isActive: !viewModel.state.isPro,
                features: [.documentLimit, .basicReminders]
            )

            PlanComparisonCard(
                title: "Pro",
                subtitle: "Unlock secure notes, attachments, advanced search, and future sync readiness.",
                priceText: "Mock",
                systemImage: "crown.fill",
                isHighlighted: true,
                isActive: viewModel.state.isPro,
                features: [.secureNotes, .attachments, .advancedSearch, .prioritySecurity, .cloudSyncPreparation]
            )
        }
    }

    private func proAdvantages(_ viewModel: SubscriptionViewModel) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            Text("Why Pro")
                .font(.title2.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)

            Text("Pro is planned for users who need safer document notes, richer reminders, attachments, and future backup readiness.")
                .font(.subheadline)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)

            VStack(spacing: AppTheme.Spacing.medium) {
                PaywallFeatureRow(title: "Keep sensitive context close", summary: "Secure notes stay tied to the document that needs them.", systemImage: "lock.shield.fill", isIncluded: true)
                PaywallFeatureRow(title: "Prepare for files", summary: "Photo and PDF attachment support is planned behind the Pro decision gate.", systemImage: "paperclip", isIncluded: true)
                PaywallFeatureRow(title: "Search with more confidence", summary: "Advanced filters can later include dates, categories, file state, and reminder status.", systemImage: "line.3.horizontal.decrease.circle.fill", isIncluded: true)
            }

            MockUpgradeButton(
                isPro: viewModel.state.isPro,
                upgradeAction: viewModel.upgradeToPro,
                downgradeAction: viewModel.downgradeToFree
            )
        }
    }

    private func featureMatrix(_ viewModel: SubscriptionViewModel) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            Text("Feature decision matrix")
                .font(.title2.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)

            Text("These locks are mock-only and can change while the Free / Pro product decision is finalized.")
                .font(.subheadline)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)

            ForEach(PlanFeature.allCases) { feature in
                ProLockView(feature: feature, isLocked: viewModel.isLocked(feature)) {
                    viewModel.upgradeToPro()
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        SubscriptionView()
            .environment(MockSubscriptionService())
    }
}
