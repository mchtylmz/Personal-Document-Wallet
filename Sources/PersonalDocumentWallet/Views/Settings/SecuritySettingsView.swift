import SwiftUI

struct SecuritySettingsView: View {
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @AppStorage("security.pinLockPreviewEnabled") private var pinLockPreviewEnabled = false
    @AppStorage("security.biometricPreviewEnabled") private var biometricPreviewEnabled = false
    @AppStorage("security.localOnlyAcknowledged") private var localOnlyAcknowledged = true

    private var viewModel: SecuritySettingsViewModel {
        SecuritySettingsViewModel(isPro: subscriptionService.state.isPro)
    }

    var body: some View {
        Form {
            Section {
                SettingsInfoRow(
                    title: "Local-first data",
                    summary: viewModel.localDataSummary,
                    systemImage: "externaldrive.fill",
                    tint: AppTheme.ColorToken.primary
                )

                Toggle("Local-only mode acknowledged", isOn: $localOnlyAcknowledged)
            } header: {
                Text("Data")
            } footer: {
                Text("Cloud backup, export, private files, and encrypted sync are future product decisions.")
            }

            Section {
                Toggle("PIN lock placeholder", isOn: $pinLockPreviewEnabled)
                    .disabled(subscriptionService.state.isPro == false)

                Toggle("Biometric lock placeholder", isOn: $biometricPreviewEnabled)
                    .disabled(subscriptionService.state.isPro == false)

                SettingsInfoRow(
                    title: "PIN and biometric lock",
                    summary: viewModel.lockSummary,
                    systemImage: subscriptionService.state.isPro ? "lock.open.fill" : "lock.fill",
                    tint: subscriptionService.state.isPro ? AppTheme.ColorToken.success : AppTheme.ColorToken.pro,
                    badgeText: subscriptionService.state.isPro ? "Mock" : "Pro"
                )
            } header: {
                Text("App lock")
            } footer: {
                Text("LocalAuthentication integration is planned later. These controls do not activate real PIN or biometric protection yet.")
            }

            Section {
                SettingsInfoRow(
                    title: "Private files",
                    summary: "Photo/PDF attachments and private file storage are not active yet. Avoid importing real sensitive documents during the mock phase.",
                    systemImage: "folder.badge.gearshape",
                    tint: AppTheme.ColorToken.warning,
                    badgeText: "Future"
                )

                SettingsInfoRow(
                    title: "Export and backup",
                    summary: "Manual export, secure backup, and cloud restore can be evaluated after local document flows stabilize.",
                    systemImage: "arrow.up.doc.fill",
                    tint: AppTheme.ColorToken.primary,
                    badgeText: "Planned"
                )
            } header: {
                Text("Future security")
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Security")
    }
}

#Preview {
    NavigationStack {
        SecuritySettingsView()
            .environment(MockSubscriptionService())
    }
}
