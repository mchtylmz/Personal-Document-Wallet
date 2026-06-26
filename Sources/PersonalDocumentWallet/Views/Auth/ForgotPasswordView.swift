import SwiftUI

struct ForgotPasswordView: View {
    @State private var viewModel = ForgotPasswordViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                AuthHeroView(
                    title: "Reset password",
                    subtitle: "Send a mock reset message for the entered email address.",
                    systemImage: "envelope.badge.shield.half.filled"
                )

                VStack(spacing: AppTheme.Spacing.medium) {
                    TextField("Email", text: $viewModel.email)
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding(AppTheme.Spacing.large)
                        .background(AppTheme.ColorToken.cardBackground)
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                    if let errorMessage = viewModel.errorMessage {
                        AuthMessageView(message: errorMessage, isError: true)
                    }

                    if let successMessage = viewModel.successMessage {
                        AuthMessageView(message: successMessage, isError: false)
                    }

                    Button {
                        Task { await viewModel.sendResetLink() }
                    } label: {
                        if viewModel.isSubmitting {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Label("Send reset link", systemImage: "paperplane.fill")
                        }
                    }
                    .buttonStyle(.primaryApp)
                    .disabled(viewModel.isSubmitting)
                }

                AuthInfoCard(
                    title: "Future backend",
                    message: "Real email delivery will be connected later through the PHP backend auth API.",
                    systemImage: "server.rack"
                )
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Forgot Password")
    }
}

#Preview {
    NavigationStack {
        ForgotPasswordView()
    }
}
