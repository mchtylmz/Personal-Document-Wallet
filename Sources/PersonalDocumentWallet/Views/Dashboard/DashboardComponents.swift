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

struct HomeSummaryPill: View {
    let value: String
    let title: String
    let systemImage: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
            HStack(spacing: AppTheme.Spacing.xSmall) {
                Image(systemName: systemImage)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(tint)

                Text(title)
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .textCase(.uppercase)
                    .lineLimit(1)
            }

            Text(value)
                .font(.headline.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.72)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppTheme.Spacing.medium)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(tint.opacity(0.16), lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 8, y: 4)
    }
}

struct MinimalHomeSummaryCard: View {
    let statusTitle: String
    let statusSubtitle: String
    let documentCount: Int
    let plan: MembershipPlan
    let needsAttention: Bool
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: needsAttention ? "bell.badge.fill" : "checkmark.seal.fill")
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(tint)
                    .frame(width: 38, height: 38)
                    .background(tint.opacity(0.1))
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(statusTitle)
                        .font(.headline.weight(.bold))
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)

                    Text(statusSubtitle)
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: AppTheme.Spacing.small)

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .padding(.top, AppTheme.Spacing.small)
            }

            Divider()

            HStack(spacing: AppTheme.Spacing.large) {
                MinimalHomeFact(value: "\(documentCount)", title: "Documents")
                MinimalHomeFact(value: plan.rawValue, title: "Plan")
                Spacer()
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        )
    }
}

struct ModernHomeHeroCard: View {
    let greeting: String
    let statusTitle: String
    let statusSubtitle: String
    let documentCount: Int
    let attentionCount: Int
    let plan: MembershipPlan
    let needsAttention: Bool
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                    Text(greeting)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)

                    Text(statusTitle)
                        .font(.title2.weight(.bold))
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .lineLimit(2)
                        .minimumScaleFactor(0.82)

                    Text(statusSubtitle)
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: AppTheme.Spacing.small)

                HomeDocumentStackIllustration(needsAttention: needsAttention, tint: tint)
                    .frame(width: 104, height: 104)
            }

            HStack(spacing: AppTheme.Spacing.small) {
                ModernHomeStatChip(
                    value: "\(documentCount)",
                    title: "Documents",
                    systemImage: "doc.text.fill",
                    tint: AppTheme.ColorToken.primary
                )

                ModernHomeStatChip(
                    value: "\(attentionCount)",
                    title: "Attention",
                    systemImage: needsAttention ? "bell.badge.fill" : "checkmark.seal.fill",
                    tint: tint
                )

                ModernHomeStatChip(
                    value: plan.rawValue,
                    title: "Plan",
                    systemImage: plan.systemImage,
                    tint: plan.color
                )
            }
        }
        .padding(AppTheme.Spacing.large)
        .background {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            AppTheme.ColorToken.cardBackground,
                            AppTheme.ColorToken.primarySoft.opacity(0.72),
                            tint.opacity(0.08)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        }
        .overlay(alignment: .bottomTrailing) {
            HeroCornerLines()
                .stroke(AppTheme.ColorToken.primary.opacity(0.08), lineWidth: 1)
                .frame(width: 112, height: 72)
                .padding(AppTheme.Spacing.medium)
        }
        .overlay {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        }
        .shadow(color: AppTheme.ColorToken.primary.opacity(0.10), radius: 18, y: 10)
    }
}

private struct HomeDocumentStackIllustration: View {
    let needsAttention: Bool
    let tint: Color

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(AppTheme.ColorToken.cardBackground.opacity(0.72))
                .frame(width: 86, height: 70)
                .rotationEffect(.degrees(-8))
                .offset(x: -8, y: 10)
                .overlay {
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(AppTheme.ColorToken.border, lineWidth: 1)
                        .rotationEffect(.degrees(-8))
                        .offset(x: -8, y: 10)
                }

            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(AppTheme.ColorToken.cardBackground)
                .frame(width: 88, height: 78)
                .shadow(color: AppTheme.Shadow.cardColor, radius: 12, y: 7)

            VStack(spacing: AppTheme.Spacing.small) {
                Image(systemName: needsAttention ? "calendar.badge.exclamationmark" : "checkmark.shield.fill")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(tint)
                    .frame(width: 44, height: 44)
                    .background(tint.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                HStack(spacing: 4) {
                    Capsule()
                        .fill(AppTheme.ColorToken.primary.opacity(0.22))
                        .frame(width: 28, height: 4)
                    Capsule()
                        .fill(tint.opacity(0.4))
                        .frame(width: 14, height: 4)
                }
            }

            Text(needsAttention ? "Due" : "Safe")
                .font(.caption2.weight(.bold))
                .foregroundStyle(needsAttention ? AppTheme.ColorToken.warning : AppTheme.ColorToken.success)
                .padding(.horizontal, 8)
                .padding(.vertical, 5)
                .background(AppTheme.ColorToken.cardBackground)
                .clipShape(Capsule())
                .shadow(color: AppTheme.Shadow.cardColor, radius: 8, y: 4)
                .offset(x: 24, y: -38)
        }
    }
}

private struct ModernHomeStatChip: View {
    let value: String
    let title: String
    let systemImage: String
    let tint: Color

    var body: some View {
        HStack(spacing: AppTheme.Spacing.small) {
            Image(systemName: systemImage)
                .font(.caption.weight(.bold))
                .foregroundStyle(tint)

            VStack(alignment: .leading, spacing: 1) {
                Text(value)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)

                Text(title)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, AppTheme.Spacing.small)
        .padding(.vertical, AppTheme.Spacing.small)
        .background(AppTheme.ColorToken.cardBackground.opacity(0.82))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous)
                .stroke(tint.opacity(0.12), lineWidth: 1)
        }
    }
}

struct DecoratedHomeAction: View {
    let title: String
    let subtitle: String
    let systemImage: String
    let tint: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: AppTheme.Spacing.medium) {
                Image(systemName: systemImage)
                    .font(.headline.weight(.bold))
                    .foregroundStyle(tint)
                    .frame(width: 42, height: 42)
                    .background(tint.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.headline.weight(.bold))
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .lineLimit(1)
                }

                Spacer(minLength: 0)
            }
            .padding(AppTheme.Spacing.medium)
            .background(AppTheme.ColorToken.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                    .stroke(tint.opacity(0.16), lineWidth: 1)
            }
            .shadow(color: AppTheme.Shadow.cardColor, radius: 8, y: 5)
        }
        .buttonStyle(.plain)
    }
}

private struct HeroCornerLines: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let step = rect.height / 4

        for index in 0...4 {
            let y = CGFloat(index) * step
            path.move(to: CGPoint(x: rect.maxX - 24, y: y))
            path.addLine(to: CGPoint(x: rect.maxX, y: y + 18))
        }

        return path
    }
}

private struct MinimalHomeFact: View {
    let value: String
    let title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.primary)

            Text(title)
                .font(.caption2.weight(.semibold))
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .textCase(.uppercase)
        }
    }
}

struct MinimalHomeAction: View {
    let title: String
    let systemImage: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: AppTheme.Spacing.small) {
                Image(systemName: systemImage)
                    .font(.subheadline.weight(.bold))

                Text(title)
                    .font(.subheadline.weight(.bold))
            }
            .foregroundStyle(AppTheme.ColorToken.primary)
            .frame(maxWidth: .infinity)
            .frame(height: 46)
            .background(AppTheme.ColorToken.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous)
                    .stroke(AppTheme.ColorToken.border, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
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

struct CalmHomeEmptyCard: View {
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: "checkmark.seal.fill")
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(AppTheme.ColorToken.success)
                    .frame(width: 42, height: 42)
                    .background(AppTheme.ColorToken.success.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text("No urgent dates")
                        .font(.headline.weight(.bold))
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Text("Documents expiring soon will appear here. Add a new document when something important needs tracking.")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            Button(action: action) {
                Label("Add document", systemImage: "plus")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.secondaryApp)
        }
        .padding(AppTheme.Spacing.medium)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.success.opacity(0.18), lineWidth: 1)
        )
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

struct MinimalDocumentRow: View {
    let document: WalletDocument
    let showsStatus: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: AppTheme.Spacing.medium) {
                Image(systemName: document.category.systemImage)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(showsStatus ? document.status.color : AppTheme.ColorToken.primary)
                    .frame(width: 36, height: 36)
                    .background((showsStatus ? document.status.color : AppTheme.ColorToken.primary).opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.small, style: .continuous))

                VStack(alignment: .leading, spacing: 3) {
                    Text(document.title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .lineLimit(1)

                    Text(showsStatus ? document.remainingText : document.category.rawValue)
                        .font(.caption)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .lineLimit(1)
                }

                Spacer()

                if showsStatus {
                    Text(document.status.rawValue)
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(document.status.color)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 4)
                        .background(document.status.color.opacity(0.1))
                        .clipShape(Capsule())
                } else {
                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }
            }
            .padding(.horizontal, AppTheme.Spacing.medium)
            .padding(.vertical, AppTheme.Spacing.small)
            .contentShape(Rectangle())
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

extension View {
    func homeListGroup() -> some View {
        background(AppTheme.ColorToken.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                    .stroke(AppTheme.ColorToken.border, lineWidth: 1)
            )
    }
}
