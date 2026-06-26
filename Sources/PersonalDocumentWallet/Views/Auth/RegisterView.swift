import SwiftUI

struct RegisterView: View {
    @Environment(MockUserSession.self) private var session
    @State private var viewModel: RegisterViewModel?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                AuthHeroView(
                    title: "Create account",
                    subtitle: "Start with a mock Free account. Pro upgrade remains a local mock state in this phase.",
                    systemImage: "person.badge.plus.fill"
                )

                form

                AuthInfoCard(
                    title: "Free account",
                    message: "Registration is local and mock-only. Real account creation will connect to the future PHP backend.",
                    systemImage: "person.crop.circle"
                )
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Register")
        .onAppear {
            if viewModel == nil {
                viewModel = RegisterViewModel(session: session)
            }
        }
    }

    private var form: some View {
        VStack(spacing: AppTheme.Spacing.medium) {
            TextField("Full name", text: fullNameBinding)
                .textContentType(.name)
                .padding(AppTheme.Spacing.large)
                .background(AppTheme.ColorToken.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            TextField("Email", text: emailBinding)
                .textContentType(.emailAddress)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding(AppTheme.Spacing.large)
                .background(AppTheme.ColorToken.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            SecureField("Password", text: passwordBinding)
                .textContentType(.newPassword)
                .padding(AppTheme.Spacing.large)
                .background(AppTheme.ColorToken.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            SecureField("Confirm password", text: confirmPasswordBinding)
                .textContentType(.newPassword)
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
                Task { await viewModel?.register() }
            } label: {
                if viewModel?.isSubmitting == true {
                    ProgressView()
                        .tint(.white)
                } else {
                    Label("Create Free account", systemImage: "checkmark.circle.fill")
                }
            }
            .buttonStyle(.primaryApp)
            .disabled(viewModel?.isSubmitting == true)
        }
    }

    private var fullNameBinding: Binding<String> {
        Binding(get: { viewModel?.fullName ?? "" }, set: { viewModel?.fullName = $0 })
    }

    private var emailBinding: Binding<String> {
        Binding(get: { viewModel?.email ?? "" }, set: { viewModel?.email = $0 })
    }

    private var passwordBinding: Binding<String> {
        Binding(get: { viewModel?.password ?? "" }, set: { viewModel?.password = $0 })
    }

    private var confirmPasswordBinding: Binding<String> {
        Binding(get: { viewModel?.confirmPassword ?? "" }, set: { viewModel?.confirmPassword = $0 })
    }
}

#Preview {
    NavigationStack {
        RegisterView()
            .environment(MockUserSession(hasCompletedOnboarding: true))
    }
}
