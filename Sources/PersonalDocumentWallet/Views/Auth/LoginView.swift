import SwiftUI

struct LoginView: View {
    @Environment(MockUserSession.self) private var session
    @State private var viewModel: LoginViewModel?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                    AuthHeroView(
                        title: "Sign in",
                        subtitle: "Use mock login to open your local demo document wallet.",
                        systemImage: "person.crop.circle.badge.checkmark"
                    )

                    form
                    demoInfo
                    navigationLinks
                }
                .padding(AppTheme.Spacing.xLarge)
            }
            .background(AppTheme.ColorToken.screenBackground)
            .navigationTitle("Login")
            .onAppear {
                if viewModel == nil {
                    viewModel = LoginViewModel(session: session)
                }
            }
        }
    }

    private var form: some View {
        VStack(spacing: AppTheme.Spacing.medium) {
            TextField("Email", text: emailBinding)
                .textContentType(.emailAddress)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding(AppTheme.Spacing.large)
                .background(AppTheme.ColorToken.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            SecureField("Password", text: passwordBinding)
                .textContentType(.password)
                .padding(AppTheme.Spacing.large)
                .background(AppTheme.ColorToken.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            if let errorMessage = viewModel?.errorMessage {
                AuthMessageView(message: errorMessage, isError: true)
            }

            if let successMessage = viewModel?.successMessage {
                AuthMessageView(message: successMessage, isError: false)
            }

            Button {
                Task { await viewModel?.login() }
            } label: {
                if viewModel?.isSubmitting == true {
                    ProgressView()
                        .tint(.white)
                } else {
                    Label("Login", systemImage: "arrow.right.circle.fill")
                }
            }
            .buttonStyle(.primaryApp)
            .disabled(viewModel?.isSubmitting == true)
        }
    }

    private var demoInfo: some View {
        AuthInfoCard(
            title: "Demo login",
            message: "Email: demo@example.com\nPassword: password123\nThis project currently uses mock login and does not require a real backend.",
            systemImage: "key.fill"
        )
    }

    private var navigationLinks: some View {
        VStack(spacing: AppTheme.Spacing.medium) {
            NavigationLink {
                ForgotPasswordView()
            } label: {
                Label("Forgot password", systemImage: "questionmark.circle")
            }
            .buttonStyle(.secondaryApp)

            NavigationLink {
                RegisterView()
            } label: {
                Label("Create Free account", systemImage: "person.badge.plus")
            }
            .buttonStyle(.secondaryApp)
        }
    }

    private var emailBinding: Binding<String> {
        Binding(
            get: { viewModel?.email ?? "" },
            set: { viewModel?.email = $0 }
        )
    }

    private var passwordBinding: Binding<String> {
        Binding(
            get: { viewModel?.password ?? "" },
            set: { viewModel?.password = $0 }
        )
    }
}

#Preview {
    LoginView()
        .environment(MockUserSession(hasCompletedOnboarding: true))
}
