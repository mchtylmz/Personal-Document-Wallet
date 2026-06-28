import SwiftUI

struct OnboardingView: View {
    @Environment(MockUserSession.self) private var session
    @State private var selectedPage = 0

    private let pages = OnboardingPage.pages

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                onboardingHeader

                TabView(selection: $selectedPage) {
                    ForEach(pages.indices, id: \.self) { index in
                        OnboardingPageView(page: pages[index])
                            .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))

                VStack(spacing: AppTheme.Spacing.large) {
                    OnboardingPageIndicator(count: pages.count, selectedIndex: selectedPage)

                    Button {
                        primaryAction()
                    } label: {
                        HStack(spacing: AppTheme.Spacing.small) {
                            Text(isLastPage ? "Get Started" : "Continue")
                            Image(systemName: "arrow.right")
                        }
                    }
                    .buttonStyle(.primaryApp)

                    Button {
                        session.completeOnboarding()
                    } label: {
                        Text(isLastPage ? "Cancel anytime during trial" : "Local-first demo experience")
                            .font(.caption.weight(.bold))
                            .textCase(isLastPage ? .uppercase : nil)
                            .tracking(isLastPage ? 1.2 : 0)
                            .foregroundStyle(isLastPage ? AppTheme.ColorToken.secondaryText : AppTheme.ColorToken.primary)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, AppTheme.Spacing.xLarge)
                .padding(.bottom, AppTheme.Spacing.xLarge)
            }
            .background(onboardingBackground)
            .navigationBarHidden(true)
        }
    }

    private var onboardingHeader: some View {
        HStack {
            HStack(spacing: AppTheme.Spacing.small) {
                Image(systemName: "lock.square")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(AppTheme.ColorToken.primary)

                Text("Vault")
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(.primary)
            }

            Spacer()

            Button("Skip") {
                session.completeOnboarding()
            }
            .font(.headline.weight(.semibold))
            .foregroundStyle(AppTheme.ColorToken.primary)
            .buttonStyle(.plain)
        }
        .padding(.horizontal, AppTheme.Spacing.xLarge)
        .padding(.top, AppTheme.Spacing.large)
        .padding(.bottom, AppTheme.Spacing.small)
    }

    private var onboardingBackground: some View {
        LinearGradient(
            colors: [
                AppTheme.ColorToken.screenBackground,
                AppTheme.ColorToken.primarySoft.opacity(0.8),
                AppTheme.ColorToken.screenBackground
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }

    private var isLastPage: Bool {
        selectedPage == pages.count - 1
    }

    private func primaryAction() {
        if isLastPage {
            session.completeOnboarding()
        } else {
            withAnimation(.snappy(duration: 0.24)) {
                selectedPage += 1
            }
        }
    }
}

private struct OnboardingPage: Identifiable {
    let id: String
    let title: String
    let message: String
    let kind: OnboardingVisualKind

    static let pages = [
        OnboardingPage(
            id: "documents",
            title: "Never miss an important document date",
            message: "Track passports, visas, insurance, warranties and subscriptions in one secure place.",
            kind: .documents
        ),
        OnboardingPage(
            id: "reminders",
            title: "Get reminders before documents expire",
            message: "See urgent, expiring soon and active documents at a glance.",
            kind: .reminders
        ),
        OnboardingPage(
            id: "plans",
            title: "Start free, upgrade when you need more",
            message: "Use essential tracking for free. Unlock advanced reminders and secure notes with Pro.",
            kind: .plans
        )
    ]
}

private enum OnboardingVisualKind {
    case documents
    case reminders
    case plans
}

private struct OnboardingPageView: View {
    let page: OnboardingPage

    var body: some View {
        VStack(spacing: AppTheme.Spacing.xLarge) {
            visual
                .frame(maxWidth: .infinity)
                .frame(height: 440)
                .padding(.horizontal, AppTheme.Spacing.xLarge)

            VStack(spacing: AppTheme.Spacing.large) {
                Text(page.title)
                    .font(.title2.weight(.semibold))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)

                Text(page.message)
                    .font(.body)
                    .lineSpacing(4)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, AppTheme.Spacing.xLarge)

            Spacer(minLength: 0)
        }
        .padding(.top, AppTheme.Spacing.medium)
    }

    @ViewBuilder
    private var visual: some View {
        switch page.kind {
        case .documents:
            DocumentStackIllustration()
        case .reminders:
            ReminderStackIllustration()
        case .plans:
            PlanStackIllustration()
        }
    }
}

private struct DocumentStackIllustration: View {
    var body: some View {
        ZStack(alignment: .top) {
            documentCard(
                title: "Car Warranty",
                subtitle: "",
                icon: "doc.text",
                iconColor: Color(red: 0.70, green: 0.63, blue: 0.52),
                iconBackground: Color(red: 0.95, green: 0.90, blue: 0.82),
                opacity: 0.42
            )
            .frame(height: 86)
            .offset(x: 12, y: 210)

            documentCard(
                title: "Health Insurance",
                subtitle: "Renew Jan 15, 2025",
                icon: "shield.lefthalf.filled",
                iconColor: Color(red: 0.09, green: 0.50, blue: 0.45),
                iconBackground: Color(red: 0.53, green: 0.95, blue: 0.88),
                opacity: 0.64
            )
            .frame(height: 112)
            .offset(x: 0, y: 132)

            documentCard(
                title: "Passport",
                subtitle: "Due in 14 days - Oct 24, 2024",
                icon: "airplane",
                iconColor: AppTheme.ColorToken.primary,
                iconBackground: Color(red: 0.70, green: 0.88, blue: 1.0),
                opacity: 1
            )
            .frame(height: 116)
            .offset(y: 52)

            FloatingIconCard(systemImage: "calendar.badge.clock", tint: AppTheme.ColorToken.warning)
                .offset(x: 116, y: 18)
        }
        .padding(.top, AppTheme.Spacing.large)
    }

    private func documentCard(
        title: String,
        subtitle: String,
        icon: String,
        iconColor: Color,
        iconBackground: Color,
        opacity: Double
    ) -> some View {
        HStack(spacing: AppTheme.Spacing.large) {
            RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous)
                .fill(iconBackground)
                .frame(width: 68, height: 68)
                .overlay {
                    Image(systemName: icon)
                        .font(.title2.weight(.bold))
                        .foregroundStyle(iconColor)
                }

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text(title)
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(.primary)

                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }
            }

            Spacer()
        }
        .padding(AppTheme.Spacing.large)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: AppTheme.Shadow.cardColor, radius: 18, x: 0, y: 12)
        .opacity(opacity)
    }
}

private struct ReminderStackIllustration: View {
    var body: some View {
        ZStack(alignment: .topTrailing) {
            VStack(spacing: AppTheme.Spacing.large) {
                reminderCard(
                    status: "EXPIRES TODAY",
                    title: "Passport ID",
                    icon: "exclamationmark.triangle",
                    tint: AppTheme.ColorToken.danger,
                    background: Color(red: 0.96, green: 0.88, blue: 0.89),
                    trailing: "URGENT"
                )

                reminderCard(
                    status: "IN 5 DAYS",
                    title: "Car Insurance",
                    icon: "clock",
                    tint: Color(red: 0.55, green: 0.34, blue: 0.02),
                    background: Color(red: 0.96, green: 0.92, blue: 0.84),
                    trailing: nil
                )

                reminderCard(
                    status: "ACTIVE",
                    title: "Rental Lease",
                    icon: "seal",
                    tint: Color(red: 0.04, green: 0.48, blue: 0.42),
                    background: Color(red: 0.84, green: 0.94, blue: 0.92),
                    trailing: nil
                )
            }
            .padding(.top, 70)

            HStack(spacing: AppTheme.Spacing.small) {
                Circle()
                    .fill(AppTheme.ColorToken.danger)
                    .frame(width: 10, height: 10)

                Text("RENEWAL REMINDER")
                    .font(.caption.weight(.black))
                    .tracking(1)
            }
            .padding(.horizontal, AppTheme.Spacing.large)
            .padding(.vertical, AppTheme.Spacing.medium)
            .background(.regularMaterial)
            .clipShape(Capsule())
            .shadow(color: AppTheme.Shadow.cardColor, radius: 14, x: 0, y: 8)
        }
    }

    private func reminderCard(
        status: String,
        title: String,
        icon: String,
        tint: Color,
        background: Color,
        trailing: String?
    ) -> some View {
        HStack(spacing: AppTheme.Spacing.large) {
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .fill(background)
                .frame(width: 58, height: 58)
                .overlay {
                    Image(systemName: icon)
                        .font(.title3.weight(.bold))
                        .foregroundStyle(tint)
                }

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text(status)
                    .font(.caption.weight(.black))
                    .tracking(1)
                    .foregroundStyle(tint)

                Text(title)
                    .font(.headline.weight(.bold))
                    .foregroundStyle(.primary)
            }

            Spacer()

            if let trailing {
                Text(trailing)
                    .font(.caption.weight(.black))
                    .foregroundStyle(.white)
                    .padding(.horizontal, AppTheme.Spacing.medium)
                    .padding(.vertical, AppTheme.Spacing.small)
                    .background(tint)
                    .clipShape(Capsule())
            } else {
                Image(systemName: "chevron.right")
                    .foregroundStyle(AppTheme.ColorToken.border)
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .shadow(color: AppTheme.Shadow.cardColor, radius: 16, x: 0, y: 10)
    }
}

private struct PlanStackIllustration: View {
    var body: some View {
        VStack(spacing: AppTheme.Spacing.medium) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                HStack {
                    VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                        Text("Starter")
                            .font(.title3.weight(.bold))

                        Text("For light users")
                            .font(.caption)
                            .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    }

                    Spacer()

                    Text("FREE")
                        .font(.caption2.weight(.black))
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .padding(.horizontal, AppTheme.Spacing.small)
                        .padding(.vertical, AppTheme.Spacing.xSmall)
                        .background(AppTheme.ColorToken.border.opacity(0.18))
                        .clipShape(Capsule())
                }

                planFeature("Standard tracking", isActive: true)
                planFeature("5 Secure Documents", isActive: true)
                planFeature("Cloud attachments", isActive: false)
            }
            .padding(AppTheme.Spacing.large)
            .background(.regularMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                HStack {
                    VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                        Text("Vault Pro")
                            .font(.title3.weight(.bold))

                        Text("Maximum power & security")
                            .font(.caption)
                    }

                    Spacer()

                    Text("PREMIUM")
                        .font(.caption2.weight(.black))
                        .padding(.horizontal, AppTheme.Spacing.small)
                        .padding(.vertical, AppTheme.Spacing.xSmall)
                        .background(.white.opacity(0.22))
                        .clipShape(Capsule())
                }

                planFeature("Everything in Starter", isActive: true, light: true)
                planFeature("Advanced reminders", isActive: true, light: true)
                planFeature("Unlimited attachments", isActive: true, light: true)
                planFeature("Biometric note locking", isActive: true, light: true)

                        Text("$1 / MONTH")
                    .font(.caption.weight(.bold))
                    .padding(.top, AppTheme.Spacing.small)
            }
            .padding(AppTheme.Spacing.large)
            .foregroundStyle(.white)
            .background(
                LinearGradient(
                    colors: [AppTheme.ColorToken.primary, Color(red: 0.17, green: 0.68, blue: 0.88)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
            .shadow(color: AppTheme.ColorToken.primary.opacity(0.18), radius: 20, x: 0, y: 14)
        }
        .padding(.top, AppTheme.Spacing.xLarge)
    }

    private func planFeature(_ title: String, isActive: Bool, light: Bool = false) -> some View {
        HStack(spacing: AppTheme.Spacing.small) {
            Image(systemName: isActive ? "checkmark.circle.fill" : "xmark.circle")
                .font(.caption)
                .foregroundStyle(light ? .white : (isActive ? AppTheme.ColorToken.success : AppTheme.ColorToken.border))

            Text(title)
                .font(.caption.weight(.semibold))
                .strikethrough(!isActive)
                .foregroundStyle(light ? .white : (isActive ? .primary : AppTheme.ColorToken.secondaryText))
        }
    }
}

private struct FloatingIconCard: View {
    let systemImage: String
    let tint: Color

    var body: some View {
        RoundedRectangle(cornerRadius: 16, style: .continuous)
            .fill(tint)
            .frame(width: 66, height: 66)
            .overlay {
                Image(systemName: systemImage)
                    .font(.title2.weight(.bold))
                    .foregroundStyle(.white)
            }
            .rotationEffect(.degrees(7))
            .shadow(color: tint.opacity(0.26), radius: 12, x: 0, y: 8)
    }
}

private struct OnboardingPageIndicator: View {
    let count: Int
    let selectedIndex: Int

    var body: some View {
        HStack(spacing: AppTheme.Spacing.small) {
            ForEach(0..<count, id: \.self) { index in
                Capsule()
                    .fill(index == selectedIndex ? AppTheme.ColorToken.primary : AppTheme.ColorToken.border)
                    .frame(width: index == selectedIndex ? 28 : 8, height: 8)
                    .animation(.snappy(duration: 0.2), value: selectedIndex)
            }
        }
        .accessibilityLabel("Onboarding page \(selectedIndex + 1) of \(count)")
    }
}

#Preview {
    OnboardingView()
        .environment(MockUserSession())
        .environment(AppearanceSettings())
}
