import SwiftUI

struct SubscriptionView: View {
    @Environment(MockSubscriptionService.self) private var subscriptionService

    var body: some View {
        let viewModel = SubscriptionViewModel(subscriptionService: subscriptionService)

        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                header(viewModel)
                valueStrip(viewModel)
                planCards(viewModel)
                mockBillingNotice
                proAdvantages(viewModel)
                featureMatrix(viewModel)
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Subscription")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func header(_ viewModel: SubscriptionViewModel) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: "crown.fill")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.pro)
                    .frame(width: 58, height: 58)
                    .background(AppTheme.ColorToken.pro.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                    HStack(spacing: AppTheme.Spacing.small) {
                        PlanBadge(plan: viewModel.state.plan)

                        Text("Mock subscription")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(AppTheme.ColorToken.pro)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(AppTheme.ColorToken.pro.opacity(0.12))
                            .clipShape(Capsule())
                    }

                    Text(viewModel.planTitle)
                        .font(.largeTitle.bold())
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Text(viewModel.planSummary)
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 0)
            }

            MockUpgradeButton(
                isPro: viewModel.state.isPro,
                upgradeAction: viewModel.upgradeToPro,
                downgradeAction: viewModel.downgradeToFree
            )
        }
        .padding(AppTheme.Spacing.large)
        .background(
            LinearGradient(
                colors: [
                    AppTheme.ColorToken.cardBackground,
                    AppTheme.ColorToken.pro.opacity(0.11),
                    AppTheme.ColorToken.primarySoft.opacity(0.32)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(AppTheme.ColorToken.pro.opacity(0.2), lineWidth: 1)
        )
        .shadow(color: AppTheme.ColorToken.pro.opacity(0.1), radius: 20, y: 12)
    }

    private func valueStrip(_ viewModel: SubscriptionViewModel) -> some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            SubscriptionValuePill(
                title: viewModel.proPriceText,
                subtitle: viewModel.proPricePeriodText,
                systemImage: "tag.fill",
                tint: AppTheme.ColorToken.pro
            )

            SubscriptionValuePill(
                title: "5 Pro tools",
                subtitle: "in mock preview",
                systemImage: "sparkles",
                tint: AppTheme.ColorToken.primary
            )

            SubscriptionValuePill(
                title: "No charge",
                subtitle: "this phase",
                systemImage: "creditcard.fill",
                tint: AppTheme.ColorToken.success
            )
        }
    }

    private var mockBillingNotice: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: "creditcard.trianglebadge.exclamationmark")
                .font(.headline.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.warning)
                .frame(width: 40, height: 40)
                .background(AppTheme.ColorToken.warning.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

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
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.warning.opacity(0.18), lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 7, y: 4)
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
                priceText: viewModel.proPriceText,
                priceSubtext: viewModel.proPricePeriodText,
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

            Text("For $1/month, Pro previews the features that make Document Wallet feel like a serious personal document vault.")
                .font(.subheadline)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)

            VStack(spacing: AppTheme.Spacing.medium) {
                PaywallFeatureRow(title: "Secure notes", summary: "Keep sensitive renewal context close to each document.", systemImage: "lock.shield.fill", isIncluded: true)
                PaywallFeatureRow(title: "Files and attachments", summary: "Prepare for protected photos and PDFs behind the Pro decision gate.", systemImage: "paperclip", isIncluded: true)
                PaywallFeatureRow(title: "Smarter search", summary: "Plan for date ranges, categories, file state, and reminder status.", systemImage: "line.3.horizontal.decrease.circle.fill", isIncluded: true)
                PaywallFeatureRow(title: "Priority security", summary: "PIN and biometric placeholders are shaped around Pro workflows.", systemImage: "faceid", isIncluded: true)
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
            Text("What unlocks")
                .font(.title2.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)

            Text("Locks are local mock previews for now, but this is the intended upgrade path for the product.")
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

private struct SubscriptionValuePill: View {
    let title: String
    let subtitle: String
    let systemImage: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
            Image(systemName: systemImage)
                .font(.caption.weight(.bold))
                .foregroundStyle(tint)
                .frame(width: 30, height: 30)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            Text(title)
                .font(.headline.bold())
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.78)

            Text(subtitle)
                .font(.caption2.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .lineLimit(1)
                .minimumScaleFactor(0.78)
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
        SubscriptionView()
            .environment(MockSubscriptionService())
    }
}
