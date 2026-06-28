import SwiftUI

struct SecureNoteLockView: View {
    let noteCount: Int
    let documentCount: Int
    let upgradeAction: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
                HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                            .fill(AppTheme.ColorToken.pro.opacity(0.12))
                            .frame(width: 64, height: 64)

                        Image(systemName: "lock.shield.fill")
                            .font(.title.weight(.bold))
                            .foregroundStyle(AppTheme.ColorToken.pro)
                    }

                    VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                        HStack(spacing: AppTheme.Spacing.small) {
                            Text("Unlock Secure Notes")
                                .font(.title.bold())
                                .foregroundStyle(.primary)
                                .fixedSize(horizontal: false, vertical: true)

                            PlanBadge(plan: .pro)
                        }

                        Text("Keep sensitive renewal notes, policy details and private follow-ups in one focused Pro area.")
                            .font(.body)
                            .foregroundStyle(AppTheme.ColorToken.secondaryText)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }

                HStack(spacing: AppTheme.Spacing.medium) {
                    SecurePreviewStat(value: "\(noteCount)", title: "ready notes", tint: AppTheme.ColorToken.primary)
                    SecurePreviewStat(value: "\(documentCount)", title: "documents", tint: AppTheme.ColorToken.success)
                }
            }

            VStack(spacing: AppTheme.Spacing.medium) {
                SecureProBenefitRow(
                    title: "Private note cards",
                    summary: "See every secure note without opening each document.",
                    systemImage: "note.text",
                    tint: AppTheme.ColorToken.primary
                )

                SecureProBenefitRow(
                    title: "PIN and biometric ready",
                    summary: "Prepared for LocalAuthentication placeholders in the next security step.",
                    systemImage: "faceid",
                    tint: AppTheme.ColorToken.success
                )

                SecureProBenefitRow(
                    title: "Attachment-ready workflow",
                    summary: "Designed to pair with future photo and PDF document protection.",
                    systemImage: "paperclip",
                    tint: AppTheme.ColorToken.warning
                )
            }

            VStack(spacing: AppTheme.Spacing.medium) {
                Button {
                    upgradeAction()
                } label: {
                    HStack {
                        Label("Upgrade to Pro for $1", systemImage: "sparkles")
                            .fontWeight(.bold)

                        Spacer()

                        Image(systemName: "arrow.right")
                            .font(.headline.weight(.bold))
                    }
                }
                .buttonStyle(.primaryApp)

                Text("Local mock upgrade only. No payment starts in this phase.")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(
            LinearGradient(
                colors: [
                    AppTheme.ColorToken.cardBackground,
                    AppTheme.ColorToken.pro.opacity(0.12),
                    AppTheme.ColorToken.primarySoft.opacity(0.28)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(AppTheme.ColorToken.pro.opacity(0.24), lineWidth: 1)
        )
        .shadow(color: AppTheme.ColorToken.pro.opacity(0.12), radius: 22, y: 12)
    }
}

private struct SecurePreviewStat: View {
    let value: String
    let title: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
            Text(value)
                .font(.title2.bold())
                .foregroundStyle(.primary)

            Text(title)
                .font(.caption.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .textCase(.uppercase)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppTheme.Spacing.medium)
        .background(tint.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
    }
}

private struct SecureProBenefitRow: View {
    let title: String
    let summary: String
    let systemImage: String
    let tint: Color

    var body: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: systemImage)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(tint)
                .frame(width: 38, height: 38)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(summary)
                    .font(.caption)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(AppTheme.Spacing.medium)
        .background(Color(uiColor: .systemBackground).opacity(0.68))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
    }
}
