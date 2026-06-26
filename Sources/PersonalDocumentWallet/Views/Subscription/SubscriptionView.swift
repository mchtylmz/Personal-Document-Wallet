import SwiftUI

struct SubscriptionView: View {
    @Environment(MockSubscriptionService.self) private var subscriptionService

    var body: some View {
        let viewModel = SubscriptionViewModel(subscriptionService: subscriptionService)

        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                header(viewModel)
                planCards(viewModel)
                featureMatrix(viewModel)
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Subscription")
    }

    private func header(_ viewModel: SubscriptionViewModel) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            PlanBadge(plan: viewModel.state.plan)

            Text(viewModel.planTitle)
                .font(.largeTitle.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)
                .fixedSize(horizontal: false, vertical: true)

            Text(viewModel.planSummary)
                .font(.body)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func planCards(_ viewModel: SubscriptionViewModel) -> some View {
        VStack(spacing: AppTheme.Spacing.medium) {
            planCard(
                title: "Free",
                subtitle: viewModel.state.limitText,
                systemImage: "person.crop.circle",
                isActive: !viewModel.state.isPro,
                actionTitle: "Use Free",
                action: viewModel.downgradeToFree
            )

            planCard(
                title: "Pro",
                subtitle: "Unlock secure notes, attachments, advanced search, and future sync readiness.",
                systemImage: "crown.fill",
                isActive: viewModel.state.isPro,
                actionTitle: "Mock Upgrade",
                action: viewModel.upgradeToPro
            )
        }
    }

    private func planCard(
        title: String,
        subtitle: String,
        systemImage: String,
        isActive: Bool,
        actionTitle: String,
        action: @escaping () -> Void
    ) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack {
                Label(title, systemImage: systemImage)
                    .font(.title3.bold())
                    .foregroundStyle(isActive ? AppTheme.ColorToken.pro : AppTheme.ColorToken.primary)

                Spacer()

                if isActive {
                    StatusBadge(status: .secure)
                }
            }

            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)

            Button(action: action) {
                Label(actionTitle, systemImage: isActive ? "checkmark.circle.fill" : "arrow.up.circle.fill")
            }
            .appButtonStyle(isActive: isActive)
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(isActive ? AppTheme.ColorToken.pro.opacity(0.4) : AppTheme.ColorToken.border, lineWidth: 1)
        )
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

private extension View {
    @ViewBuilder
    func appButtonStyle(isActive: Bool) -> some View {
        if isActive {
            buttonStyle(.secondaryApp)
        } else {
            buttonStyle(.primaryApp)
        }
    }
}

#Preview {
    NavigationStack {
        SubscriptionView()
            .environment(MockSubscriptionService())
    }
}
