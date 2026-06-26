import SwiftUI

struct OnboardingView: View {
    @Environment(MockUserSession.self) private var session
    @State private var selectedPage = 0

    private let pages = OnboardingPage.pages

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                TabView(selection: $selectedPage) {
                    ForEach(pages.indices, id: \.self) { index in
                        OnboardingPageView(page: pages[index])
                            .tag(index)
                            .padding(.horizontal, AppTheme.Spacing.xLarge)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))

                VStack(spacing: AppTheme.Spacing.large) {
                    OnboardingPageIndicator(count: pages.count, selectedIndex: selectedPage)

                    HStack(spacing: AppTheme.Spacing.medium) {
                        if selectedPage > 0 {
                            Button {
                                moveBack()
                            } label: {
                                Label("Back", systemImage: "chevron.left")
                            }
                            .buttonStyle(.secondaryApp)
                        }

                        Button {
                            primaryAction()
                        } label: {
                            Label(primaryButtonTitle, systemImage: primaryButtonIcon)
                        }
                        .buttonStyle(.primaryApp)
                    }
                }
                .padding(.horizontal, AppTheme.Spacing.xLarge)
                .padding(.bottom, AppTheme.Spacing.xLarge)
            }
            .background(AppTheme.ColorToken.screenBackground)
            .navigationTitle("Welcome")
        }
    }

    private var isLastPage: Bool {
        selectedPage == pages.count - 1
    }

    private var primaryButtonTitle: String {
        isLastPage ? "Get Started" : "Next"
    }

    private var primaryButtonIcon: String {
        isLastPage ? "arrow.right.circle.fill" : "chevron.right"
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

    private func moveBack() {
        withAnimation(.snappy(duration: 0.24)) {
            selectedPage = max(0, selectedPage - 1)
        }
    }
}

private struct OnboardingPage: Identifiable {
    let id: String
    let title: String
    let message: String
    let imageName: String
    let badgeText: String
    let systemImage: String

    static let pages = [
        OnboardingPage(
            id: "documents",
            title: "Keep every document visible",
            message: "Track passports, visas, insurance, warranties, subscriptions, invoices, and contracts from one calm document wallet.",
            imageName: "OnboardingDocuments",
            badgeText: "Document wallet",
            systemImage: "doc.text.viewfinder"
        ),
        OnboardingPage(
            id: "reminders",
            title: "See renewal dates early",
            message: "Review upcoming and overdue documents before they become urgent, with reminder options planned for local notifications.",
            imageName: "OnboardingReminders",
            badgeText: "Expiry tracking",
            systemImage: "calendar.badge.clock"
        ),
        OnboardingPage(
            id: "privacy",
            title: "Local-first and Pro ready",
            message: "This phase uses mock login, mock subscription, and demo data while secure notes, attachments, and sync are shaped carefully.",
            imageName: "OnboardingPrivacy",
            badgeText: "Private by design",
            systemImage: "lock.shield.fill"
        )
    ]
}

private struct OnboardingPageView: View {
    let page: OnboardingPage

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                Image(page.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .frame(height: 260)
                    .padding(.top, AppTheme.Spacing.large)
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                    Label(page.badgeText, systemImage: page.systemImage)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(AppTheme.ColorToken.primarySoft)
                        .clipShape(Capsule())

                    Text(page.title)
                        .font(.largeTitle.bold())
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Text(page.message)
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .lineSpacing(3)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.bottom, AppTheme.Spacing.xLarge)
            }
        }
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
}
