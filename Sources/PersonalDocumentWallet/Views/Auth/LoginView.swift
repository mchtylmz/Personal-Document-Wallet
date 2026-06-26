import SwiftUI

struct LoginView: View {
    @Environment(MockUserSession.self) private var session
    @State private var email = "demo@example.com"
    @State private var password = "password123"
    @State private var errorMessage: String?
    @State private var successMessage: String?
    @State private var isSubmitting = false
    @State private var isShowingWebLoginSheet = false
    @State private var showsProviderAlert = false
    @State private var unavailableProvider = "Apple"

    private let authService: MockAuthServicing = MockAuthService()

    var body: some View {
        ZStack {
            loginBackground

            ScrollView {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                    topBar
                    loginHeader
                    loginOptions
                    footerNote
                }
                .padding(AppTheme.Spacing.xLarge)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .alert("\(unavailableProvider) login is not ready yet", isPresented: $showsProviderAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("This sign-in option will be connected later. Please use Web login for the current demo.")
        }
        .fullScreenCover(isPresented: $isShowingWebLoginSheet) {
            webLoginSheet
        }
        .onChange(of: session.isAuthenticated) { _, isAuthenticated in
            if isAuthenticated {
                isShowingWebLoginSheet = false
            }
        }
    }

    private var loginBackground: some View {
        LinearGradient(
            colors: [
                AppTheme.ColorToken.primarySoft.opacity(0.7),
                Color(uiColor: .systemBackground),
                AppTheme.ColorToken.success.opacity(0.08)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }

    private var topBar: some View {
        HStack {
            Text(AppInfo.displayName)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.primary)

            Spacer()

            Text("LOCAL")
                .font(.caption2.weight(.black))
                .tracking(0.8)
                .foregroundStyle(AppTheme.ColorToken.primary)
                .padding(.horizontal, AppTheme.Spacing.medium)
                .padding(.vertical, AppTheme.Spacing.small)
                .background(AppTheme.ColorToken.primarySoft)
                .clipShape(Capsule())
        }
    }

    private var loginHeader: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            Text("Sign in")
                .font(.largeTitle.bold())
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)

            Text("Keep passports, insurance, warranties and subscriptions organized locally.")
                .font(.body)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.top, AppTheme.Spacing.xLarge)
    }

    private var loginOptions: some View {
        VStack(spacing: AppTheme.Spacing.medium) {
            providerButton(
                title: "Continue with Apple",
                provider: .apple
            ) {
                unavailableProvider = "Apple"
                showsProviderAlert = true
            }

            providerButton(
                title: "Continue with Google",
                provider: .google
            ) {
                unavailableProvider = "Google"
                showsProviderAlert = true
            }

            providerButton(
                title: "Continue with Web",
                provider: .web
            ) {
                if email.isEmpty {
                    email = "demo@example.com"
                }

                if password.isEmpty {
                    password = "password123"
                }

                errorMessage = nil
                successMessage = nil
                isShowingWebLoginSheet = true
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground.opacity(0.88))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(Color.white.opacity(0.32), lineWidth: 1)
        )
        .shadow(color: AppTheme.Shadow.cardColor, radius: 16, y: 8)
    }

    private var footerNote: some View {
        Text("Apple and Google sign-in are placeholders. Use Web login for this demo.")
            .font(.footnote)
            .foregroundStyle(AppTheme.ColorToken.secondaryText)
            .frame(maxWidth: .infinity, alignment: .center)
            .multilineTextAlignment(.center)
    }

    private var webLoginSheet: some View {
        ZStack {
            webLoginBackground

            ScrollView {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                    webLoginTopBar
                    webLoginHero
                    webLoginForm
                    webLoginPrivacyNote
                }
                .padding(.horizontal, AppTheme.Spacing.xLarge)
                .padding(.top, AppTheme.Spacing.large)
                .padding(.bottom, 40)
            }
        }
        .interactiveDismissDisabled(isSubmitting)
    }

    private var webLoginBackground: some View {
        LinearGradient(
            colors: [
                AppTheme.ColorToken.primarySoft.opacity(0.95),
                Color(uiColor: .systemBackground),
                AppTheme.ColorToken.success.opacity(0.1)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }

    private var webLoginTopBar: some View {
        HStack {
            HStack(spacing: AppTheme.Spacing.small) {
                Image(systemName: "lock.shield.fill")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)

                Text("Secure web login")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)
            }
            .padding(.horizontal, AppTheme.Spacing.medium)
            .padding(.vertical, AppTheme.Spacing.small)
            .background(Color(uiColor: .systemBackground).opacity(0.72))
            .clipShape(Capsule())

            Spacer()

            Button {
                isShowingWebLoginSheet = false
            } label: {
                Image(systemName: "xmark")
                    .font(.footnote.weight(.bold))
                    .foregroundStyle(.primary)
                    .frame(width: 36, height: 36)
                    .background(Color(uiColor: .systemBackground).opacity(0.82))
                    .clipShape(Circle())
                    .shadow(color: AppTheme.Shadow.cardColor, radius: 8, y: 4)
            }
            .disabled(isSubmitting)
            .accessibilityLabel("Close web login")
        }
    }

    private var webLoginHero: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                    Text("Welcome back")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("Sign in with the demo account and continue to your local document wallet.")
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: AppTheme.Spacing.medium)

                Image(systemName: "person.crop.circle.badge.checkmark")
                    .font(.system(size: 38, weight: .semibold))
                    .foregroundStyle(AppTheme.ColorToken.primary)
                    .frame(width: 72, height: 72)
                    .background(Color(uiColor: .systemBackground).opacity(0.78))
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .shadow(color: AppTheme.ColorToken.primary.opacity(0.12), radius: 18, y: 10)
            }

            HStack(spacing: AppTheme.Spacing.small) {
                LoginTrustChip(title: "Mock auth", systemImage: "checkmark.seal.fill", tint: AppTheme.ColorToken.success)
                LoginTrustChip(title: "Local-first", systemImage: "internaldrive.fill", tint: AppTheme.ColorToken.primary)
            }
        }
    }

    private var webLoginForm: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text("Account")
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text("Demo credentials are prefilled for this build.")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
            }

            VStack(spacing: AppTheme.Spacing.medium) {
                LoginInputField(
                    title: "Email",
                    systemImage: "envelope.fill",
                    text: $email,
                    isSecure: false
                )
                .textContentType(.emailAddress)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

                LoginInputField(
                    title: "Password",
                    systemImage: "key.fill",
                    text: $password,
                    isSecure: true
                )
                .textContentType(.password)
            }

            demoCredentials

            if let errorMessage {
                AuthMessageView(message: errorMessage, isError: true)
            }

            if let successMessage {
                AuthMessageView(message: successMessage, isError: false)
            }

            Button {
                Task { await submitWebLogin() }
            } label: {
                if isSubmitting {
                    HStack(spacing: AppTheme.Spacing.medium) {
                        ProgressView()
                            .tint(.white)

                        Text("Signing in...")
                            .fontWeight(.semibold)
                    }
                } else {
                    HStack {
                        Text("Sign in")
                            .fontWeight(.bold)

                        Spacer()

                        Image(systemName: "arrow.right")
                            .font(.headline.weight(.bold))
                    }
                }
            }
            .buttonStyle(.primaryApp)
            .disabled(isSubmitting)
        }
        .padding(AppTheme.Spacing.xLarge)
        .background(Color(uiColor: .systemBackground).opacity(0.86))
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(Color.white.opacity(0.55), lineWidth: 1)
        )
        .shadow(color: AppTheme.ColorToken.primary.opacity(0.12), radius: 24, y: 14)
    }

    private func submitWebLogin() async {
        guard !isSubmitting else { return }

        isSubmitting = true
        errorMessage = nil
        successMessage = nil
        defer { isSubmitting = false }

        do {
            let result = try await authService.login(email: email, password: password)
            successMessage = "Preparing your wallet..."
            try? await Task.sleep(for: .seconds(3))
            session.signIn(as: result.user)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private var demoCredentials: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
            HStack {
                Label("Demo account", systemImage: "sparkles")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)

                Spacer()

                Text("READY")
                    .font(.caption2.weight(.black))
                    .tracking(0.8)
                    .foregroundStyle(AppTheme.ColorToken.success)
            }

            VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                credentialRow(title: "Email", value: "demo@example.com")
                credentialRow(title: "Password", value: "password123")
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppTheme.Spacing.medium)
        .background(AppTheme.ColorToken.primarySoft.opacity(0.7))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous)
                .stroke(AppTheme.ColorToken.primary.opacity(0.12), lineWidth: 1)
        )
    }

    private var webLoginPrivacyNote: some View {
        Label("This screen uses mock login and does not require a real backend.", systemImage: "lock.fill")
            .font(.footnote)
            .foregroundStyle(AppTheme.ColorToken.secondaryText)
            .frame(maxWidth: .infinity, alignment: .center)
            .multilineTextAlignment(.center)
            .padding(.horizontal, AppTheme.Spacing.large)
    }

    private func credentialRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .font(.subheadline)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)

            Spacer()

            Text(value)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.primary)
        }
    }

    private func providerButton(title: String, provider: LoginProvider, action: @escaping () -> Void) -> some View {
        Button {
            action()
        } label: {
            HStack(spacing: AppTheme.Spacing.medium) {
                provider.logo
                    .frame(width: 28, height: 28)

                Text(title)
                    .font(.headline)
                    .foregroundStyle(provider.textColor)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.bold))
                    .foregroundStyle(provider.chevronColor)
            }
            .padding(AppTheme.Spacing.large)
            .background(provider.background)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                    .stroke(provider.borderColor, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
    }

}

private struct LoginTrustChip: View {
    let title: String
    let systemImage: String
    let tint: Color

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.caption.weight(.bold))
            .foregroundStyle(tint)
            .padding(.horizontal, AppTheme.Spacing.medium)
            .padding(.vertical, AppTheme.Spacing.small)
            .background(Color(uiColor: .systemBackground).opacity(0.76))
            .clipShape(Capsule())
            .overlay(
                Capsule()
                    .stroke(tint.opacity(0.16), lineWidth: 1)
            )
    }
}

private struct LoginInputField: View {
    let title: String
    let systemImage: String
    @Binding var text: String
    let isSecure: Bool

    var body: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            Image(systemName: systemImage)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(AppTheme.ColorToken.primary)
                .frame(width: 36, height: 36)
                .background(AppTheme.ColorToken.primarySoft)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)

                Group {
                    if isSecure {
                        SecureField(title, text: $text)
                    } else {
                        TextField(title, text: $text)
                    }
                }
                .font(.body.weight(.semibold))
                .foregroundStyle(.primary)
            }
        }
        .padding(AppTheme.Spacing.medium)
        .background(Color(uiColor: .secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        )
    }
}

private enum LoginProvider {
    case apple
    case google
    case web

    var logo: some View {
        Group {
            switch self {
            case .apple:
                Image(systemName: "apple.logo")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(width: 28, height: 28)
            case .google:
                GoogleLogoMark()
                    .frame(width: 28, height: 28)
            case .web:
                Image(systemName: "globe")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(width: 28, height: 28)
            }
        }
    }

    var textColor: Color {
        switch self {
        case .apple, .web:
            .white
        case .google:
            .primary
        }
    }

    var chevronColor: Color {
        switch self {
        case .apple, .web:
            .white.opacity(0.82)
        case .google:
            AppTheme.ColorToken.secondaryText
        }
    }

    var background: Color {
        switch self {
        case .apple:
            .black
        case .google:
            Color(uiColor: .systemBackground)
        case .web:
            AppTheme.ColorToken.primary
        }
    }

    var borderColor: Color {
        switch self {
        case .apple:
            Color.black.opacity(0.28)
        case .google:
            Color(red: 0.86, green: 0.88, blue: 0.91)
        case .web:
            AppTheme.ColorToken.primary.opacity(0.24)
        }
    }
}

private struct GoogleLogoMark: View {
    var body: some View {
        ZStack {
            Circle()
                .trim(from: 0.03, to: 0.25)
                .stroke(Color(red: 0.25, green: 0.51, blue: 0.96), style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .rotationEffect(.degrees(8))

            Circle()
                .trim(from: 0.28, to: 0.48)
                .stroke(Color(red: 0.22, green: 0.64, blue: 0.33), style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .rotationEffect(.degrees(8))

            Circle()
                .trim(from: 0.5, to: 0.68)
                .stroke(Color(red: 0.98, green: 0.74, blue: 0.02), style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .rotationEffect(.degrees(8))

            Circle()
                .trim(from: 0.7, to: 0.95)
                .stroke(Color(red: 0.92, green: 0.26, blue: 0.21), style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .rotationEffect(.degrees(8))

            Rectangle()
                .fill(Color(red: 0.25, green: 0.51, blue: 0.96))
                .frame(width: 11, height: 4)
                .offset(x: 6, y: 1)
        }
        .padding(2)
        .accessibilityHidden(true)
    }
}

private struct LoginDocumentPreview: View {
    var body: some View {
        ZStack(alignment: .topTrailing) {
            VStack(spacing: AppTheme.Spacing.medium) {
                previewRow(
                    icon: "airplane",
                    title: "Passport",
                    subtitle: "Due in 14 days",
                    tint: AppTheme.ColorToken.primary
                )

                previewRow(
                    icon: "shield.checkered",
                    title: "Insurance",
                    subtitle: "Renew Jan 15",
                    tint: AppTheme.ColorToken.success
                )
                .opacity(0.62)
                .offset(x: 18)
            }

            Image(systemName: "calendar.badge.clock")
                .font(.title2.weight(.bold))
                .foregroundStyle(.white)
                .frame(width: 58, height: 58)
                .background(AppTheme.ColorToken.warning)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
                .rotationEffect(.degrees(7))
                .shadow(color: AppTheme.ColorToken.warning.opacity(0.24), radius: 14, y: 8)
                .offset(x: -8, y: -18)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, AppTheme.Spacing.large)
    }

    private func previewRow(icon: String, title: String, subtitle: String, tint: Color) -> some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            Image(systemName: icon)
                .font(.headline.weight(.bold))
                .foregroundStyle(tint)
                .frame(width: 48, height: 48)
                .background(tint.opacity(0.14))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
            }

            Spacer()
        }
        .padding(AppTheme.Spacing.large)
        .background(Color(uiColor: .systemBackground).opacity(0.9))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .shadow(color: AppTheme.Shadow.cardColor, radius: 16, y: 8)
    }
}

#Preview {
    LoginView()
        .environment(MockUserSession(hasCompletedOnboarding: true))
}
