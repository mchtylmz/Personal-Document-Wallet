import SwiftUI

struct SummaryMetricCard: View {
    let title: String
    let value: String
    let systemImage: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
            Image(systemName: systemImage)
                .font(.headline)
                .foregroundStyle(tint)

            Text(value)
                .font(.title.bold())
                .foregroundStyle(AppTheme.ColorToken.primary)

            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .textCase(.uppercase)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 8, y: 4)
    }
}

struct HomeStatusPill: View {
    let title: String
    let systemImage: String
    let tint: Color

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.caption.weight(.bold))
            .foregroundStyle(tint)
            .padding(.horizontal, AppTheme.Spacing.medium)
            .padding(.vertical, AppTheme.Spacing.small)
            .background(tint.opacity(0.1))
            .clipShape(Capsule())
    }
}

struct HomeActionTile: View {
    let title: String
    let subtitle: String
    let systemImage: String
    let tint: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                Image(systemName: systemImage)
                    .font(.headline.weight(.bold))
                    .foregroundStyle(tint)
                    .frame(width: 42, height: 42)
                    .background(tint.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.headline.bold())
                        .foregroundStyle(.primary)

                    Text(subtitle)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(AppTheme.Spacing.large)
            .background(AppTheme.ColorToken.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                    .stroke(tint.opacity(0.18), lineWidth: 1)
            )
            .shadow(color: AppTheme.Shadow.cardColor, radius: 8, y: 4)
        }
        .buttonStyle(.plain)
    }
}

struct UpgradeCard: View {
    let plan: MembershipPlan
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(alignment: .top) {
                Image(systemName: plan == .pro ? "crown.fill" : "sparkles")
                    .font(.title2)
                    .foregroundStyle(AppTheme.ColorToken.pro)

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(plan == .pro ? "Pro workspace active" : "Upgrade path ready")
                        .font(.headline)
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Text(plan == .pro ? "Secure notes, attachments, advanced search, and future sync readiness are unlocked in mock mode." : "Preview Pro locks now. Real payment and StoreKit stay out of this phase.")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()
            }

            Button {
                action()
            } label: {
                Label(plan == .pro ? "Switch to Free mock" : "Upgrade to Pro for $1", systemImage: plan == .pro ? "arrow.down.circle" : "arrow.up.circle.fill")
            }
            .dashboardButtonStyle(isSecondary: plan == .pro)
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.pro.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.pro.opacity(0.28), lineWidth: 1)
        )
    }
}

private extension View {
    @ViewBuilder
    func dashboardButtonStyle(isSecondary: Bool) -> some View {
        if isSecondary {
            buttonStyle(.secondaryApp)
        } else {
            buttonStyle(.primaryApp)
        }
    }
}

struct ExpiringPreviewCard: View {
    let document: WalletDocument
    let action: () -> Void

    var body: some View {
        Button {
            action()
        } label: {
            HStack(alignment: .center, spacing: AppTheme.Spacing.medium) {
                Image(systemName: document.category.systemImage)
                    .font(.title3)
                    .foregroundStyle(document.status.color)
                    .frame(width: 42, height: 42)
                    .background(document.status.color.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(document.title)
                        .font(.headline)
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .lineLimit(1)

                    Text(document.remainingText)
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }

                Spacer()

                StatusBadge(status: document.status)
            }
            .padding(AppTheme.Spacing.large)
            .background(AppTheme.ColorToken.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                    .stroke(document.status.color.opacity(0.22), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

struct RecentDocumentRow: View {
    let document: WalletDocument
    let action: () -> Void

    var body: some View {
        Button {
            action()
        } label: {
            HStack(spacing: AppTheme.Spacing.medium) {
                Image(systemName: document.category.systemImage)
                    .font(.headline)
                    .foregroundStyle(AppTheme.ColorToken.primary)
                    .frame(width: 36, height: 36)
                    .background(AppTheme.ColorToken.primarySoft)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.small, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(document.title)
                        .font(.headline)
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .lineLimit(1)

                    Text(document.category.rawValue)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
            }
            .padding(AppTheme.Spacing.medium)
        }
        .buttonStyle(.plain)
    }
}
