import SwiftData
import SwiftUI

struct AddDocumentView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Query private var documents: [WalletDocument]
    @State private var viewModel = AddDocumentViewModel()

    var body: some View {
        Form {
            planLimitSection
            DocumentFormFields(viewModel: viewModel)
            ReminderPicker(viewModel: viewModel)
            AttachmentPlaceholderView(
                isPro: subscriptionService.state.isPro,
                hasAttachmentPlaceholder: $viewModel.hasAttachmentPlaceholder
            ) {
                subscriptionService.upgradeToPro()
            }
            messageSection
        }
        .navigationTitle("Add Document")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
            }

            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    saveDocument()
                }
                .disabled(!viewModel.canSaveRequiredFields)
            }
        }
    }

    private var planLimitSection: some View {
        Section {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: subscriptionService.state.canAddDocument() ? "checkmark.seal.fill" : "lock.fill")
                    .foregroundStyle(subscriptionService.state.canAddDocument() ? AppTheme.ColorToken.success : AppTheme.ColorToken.pro)

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text(subscriptionService.state.limitText)
                        .font(.headline)

                    Text(subscriptionService.state.canAddDocument() ? "This document will be saved locally with SwiftData." : "Mock Pro is required before saving another document.")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }
            }

            if !subscriptionService.state.canAddDocument() {
                Button {
                    subscriptionService.upgradeToPro()
                } label: {
                    Label("Mock Upgrade to Pro", systemImage: "crown.fill")
                }
            }
        }
    }

    @ViewBuilder
    private var messageSection: some View {
        if viewModel.isPastDate || viewModel.errorMessage != nil || viewModel.successMessage != nil {
            Section {
                if viewModel.isPastDate {
                    AuthMessageView(message: "The selected date is in the past.", isError: true)
                }

                if let errorMessage = viewModel.errorMessage {
                    AuthMessageView(message: errorMessage, isError: true)
                }

                if let successMessage = viewModel.successMessage {
                    AuthMessageView(message: successMessage, isError: false)
                }
            }
        }
    }

    private func saveDocument() {
        guard viewModel.validate(canAddDocument: subscriptionService.state.canAddDocument()),
              let document = viewModel.makeDocument()
        else {
            return
        }

        modelContext.insert(document)
        try? modelContext.save()
        subscriptionService.setDocumentCount(documents.count + 1)
        viewModel.markSaved()
        dismiss()
    }
}

struct DocumentFormFields: View {
    @Bindable var viewModel: AddDocumentViewModel

    var body: some View {
        Section("Document") {
            TextField("Document name", text: $viewModel.title)
                .textInputAutocapitalization(.words)

            Picker("Category", selection: $viewModel.selectedCategory) {
                Text("Select category")
                    .tag(DocumentCategory?.none)

                ForEach(DocumentCategory.allCases) { category in
                    Label(category.rawValue, systemImage: category.systemImage)
                        .tag(DocumentCategory?.some(category))
                }
            }

            DatePicker("Expiration date", selection: $viewModel.expirationDate, displayedComponents: .date)

            TextField("Description", text: $viewModel.documentDescription, axis: .vertical)
                .lineLimit(3...5)
        }

        Section {
            TextField("Secure note", text: $viewModel.secureNote, axis: .vertical)
                .lineLimit(3...6)
        } header: {
            Text("Secure note")
        } footer: {
            Text("Secure notes are a Pro candidate feature and will later connect to PIN or biometric lock placeholders.")
        }
    }
}

struct ReminderPicker: View {
    @Bindable var viewModel: AddDocumentViewModel

    var body: some View {
        Section("Reminder") {
            Picker("Preference", selection: $viewModel.reminderPreference) {
                ForEach(ReminderPreference.allCases) { preference in
                    Text(preference.rawValue)
                        .tag(preference)
                }
            }
        }
    }
}

struct AttachmentPlaceholderView: View {
    let isPro: Bool
    @Binding var hasAttachmentPlaceholder: Bool
    let upgradeAction: () -> Void

    var body: some View {
        Section {
            Toggle("Add attachment placeholder", isOn: $hasAttachmentPlaceholder)
                .disabled(!isPro)

            if isPro {
                Label("Photo and PDF attachment placeholders are enabled in mock Pro mode.", systemImage: "paperclip")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
            } else {
                Button {
                    upgradeAction()
                } label: {
                    Label("Unlock attachment placeholder with mock Pro", systemImage: "lock.fill")
                }
            }
        } header: {
            Text("Photo / PDF")
        } footer: {
            Text("PhotosUI and FileImporter integration is planned as a placeholder architecture in this phase.")
        }
    }
}

#Preview {
    NavigationStack {
        AddDocumentView()
            .environment(MockSubscriptionService(state: .init(plan: .pro, documentCount: 2, freeDocumentLimit: 5)))
            .modelContainer(for: WalletDocument.self, inMemory: true)
    }
}
