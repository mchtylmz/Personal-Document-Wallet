import SwiftData
import SwiftUI

struct AddDocumentView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Query private var documents: [WalletDocument]
    @State private var viewModel = AddDocumentViewModel()

    var body: some View {
        ZStack {
            AppTheme.ColorToken.screenBackground
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                    headerCard
                    planLimitCard
                    DocumentFormFields(viewModel: viewModel)
                    ReminderAttachmentCard(
                        viewModel: viewModel,
                        isPro: subscriptionService.state.isPro
                    ) {
                        subscriptionService.upgradeToPro()
                    }
                    messageCard
                }
                .padding(AppTheme.Spacing.xLarge)
                .padding(.bottom, 88)
            }
        }
        .navigationTitle("Add Document")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            saveBar
        }
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
    }

    private var headerCard: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
                Image(systemName: "doc.badge.plus")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)
                    .frame(width: 54, height: 54)
                    .background(AppTheme.ColorToken.primarySoft)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                    Text("New document")
                        .font(.title.bold())
                        .foregroundStyle(.primary)

                    Text("Save the key date, notes and reminder preference in your local wallet.")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 0)
            }

            HStack(spacing: AppTheme.Spacing.small) {
                AddDocumentChip(title: "Local", systemImage: "internaldrive.fill", tint: AppTheme.ColorToken.primary)
                AddDocumentChip(title: viewModel.selectedCategory?.rawValue ?? "Category", systemImage: viewModel.selectedCategory?.systemImage ?? "folder", tint: AppTheme.ColorToken.success)
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: AppTheme.Shadow.cardColor, radius: 14, y: 8)
    }

    private var planLimitCard: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: subscriptionService.state.canAddDocument() ? "checkmark.seal.fill" : "lock.fill")
                .font(.headline)
                .foregroundStyle(subscriptionService.state.canAddDocument() ? AppTheme.ColorToken.success : AppTheme.ColorToken.pro)
                .frame(width: 40, height: 40)
                .background((subscriptionService.state.canAddDocument() ? AppTheme.ColorToken.success : AppTheme.ColorToken.pro).opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text(subscriptionService.state.limitText)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(subscriptionService.state.canAddDocument() ? "This document will be saved locally with SwiftData." : "Mock Pro is required before saving another document.")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)

                if !subscriptionService.state.canAddDocument() {
                    Button {
                        subscriptionService.upgradeToPro()
                    } label: {
                        Label("Upgrade to Pro for $1", systemImage: "crown.fill")
                    }
                    .buttonStyle(.secondaryApp)
                    .padding(.top, AppTheme.Spacing.small)
                }
            }

            Spacer(minLength: 0)
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        )
    }

    @ViewBuilder
    private var messageCard: some View {
        if viewModel.isPastDate || viewModel.errorMessage != nil || viewModel.successMessage != nil {
            VStack(spacing: AppTheme.Spacing.small) {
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

    private var saveBar: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            VStack(alignment: .leading, spacing: 2) {
                Text(viewModel.canSaveRequiredFields ? "Ready to save" : "Required fields missing")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.primary)

                Text("Name and category are required.")
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
            }

            Spacer()

            Button {
                saveDocument()
            } label: {
                Label("Save", systemImage: "checkmark")
            }
            .buttonStyle(.primaryApp)
            .disabled(!viewModel.canSaveRequiredFields)
        }
        .padding(AppTheme.Spacing.medium)
        .background(.regularMaterial)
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
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            AddDocumentSectionHeader(title: "Document details", systemImage: "doc.text.fill")

            VStack(spacing: AppTheme.Spacing.medium) {
                ModernDocumentTextField(
                    title: "Document name",
                    placeholder: "Passport, visa, insurance...",
                    systemImage: "textformat",
                    text: $viewModel.title,
                    axis: .horizontal
                )
                .textInputAutocapitalization(.words)

                categoryPicker

                datePicker

                ModernDocumentTextField(
                    title: "Description",
                    placeholder: "Optional details about this document",
                    systemImage: "note.text",
                    text: $viewModel.documentDescription,
                    axis: .vertical
                )
                .lineLimit(3...5)

                ModernDocumentTextField(
                    title: "Secure note",
                    placeholder: "Private note placeholder",
                    systemImage: "lock.text.rectangle",
                    text: $viewModel.secureNote,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }
            .padding(AppTheme.Spacing.large)
            .background(AppTheme.ColorToken.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .stroke(AppTheme.ColorToken.border, lineWidth: 1)
            )
        }
    }

    private var categoryPicker: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            FieldIcon(systemImage: viewModel.selectedCategory?.systemImage ?? "folder")

            VStack(alignment: .leading, spacing: 4) {
                Text("Category")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)

                Picker("Category", selection: $viewModel.selectedCategory) {
                    Text("Select category")
                        .tag(DocumentCategory?.none)

                    ForEach(DocumentCategory.allCases) { category in
                        Label(category.rawValue, systemImage: category.systemImage)
                            .tag(DocumentCategory?.some(category))
                    }
                }
                .pickerStyle(.menu)
                .tint(.primary)
            }

            Spacer()
        }
        .modernFieldBackground()
    }

    private var datePicker: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            FieldIcon(systemImage: "calendar.badge.clock")

            DatePicker("Expiration date", selection: $viewModel.expirationDate, displayedComponents: .date)
                .font(.subheadline.weight(.semibold))
                .tint(AppTheme.ColorToken.primary)
        }
        .modernFieldBackground()
    }
}

struct ReminderAttachmentCard: View {
    @Bindable var viewModel: AddDocumentViewModel
    let isPro: Bool
    let upgradeAction: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            AddDocumentSectionHeader(title: "Reminder and files", systemImage: "bell.badge.fill")

            VStack(spacing: AppTheme.Spacing.medium) {
                HStack(spacing: AppTheme.Spacing.medium) {
                    FieldIcon(systemImage: "bell.fill")

                    Picker("Reminder", selection: $viewModel.reminderPreference) {
                        ForEach(ReminderPreference.allCases) { preference in
                            Text(preference.rawValue)
                                .tag(preference)
                        }
                    }
                    .pickerStyle(.menu)
                    .tint(.primary)

                    Spacer()
                }
                .modernFieldBackground()

                VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                    Toggle(isOn: $viewModel.hasAttachmentPlaceholder) {
                        Label(isPro ? "Attachment placeholder" : "Attachment placeholder locked", systemImage: isPro ? "paperclip" : "lock.fill")
                            .font(.subheadline.weight(.semibold))
                    }
                    .disabled(!isPro)

                    Text(isPro ? "Photo and PDF placeholders are enabled in mock Pro mode." : "Photo and PDF attachment support is planned as a Pro feature.")
                        .font(.caption)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)

                    if !isPro {
                        Button {
                            upgradeAction()
                        } label: {
                            Label("Unlock with mock Pro", systemImage: "crown.fill")
                        }
                        .buttonStyle(.secondaryApp)
                    }
                }
                .modernFieldBackground()
            }
            .padding(AppTheme.Spacing.large)
            .background(AppTheme.ColorToken.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .stroke(AppTheme.ColorToken.border, lineWidth: 1)
            )
        }
    }
}

private struct AddDocumentSectionHeader: View {
    let title: String
    let systemImage: String

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.headline.bold())
            .foregroundStyle(AppTheme.ColorToken.primary)
    }
}

private struct AddDocumentChip: View {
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

private struct ModernDocumentTextField: View {
    let title: String
    let placeholder: String
    let systemImage: String
    @Binding var text: String
    let axis: Axis

    var body: some View {
        HStack(alignment: axis == .vertical ? .top : .center, spacing: AppTheme.Spacing.medium) {
            FieldIcon(systemImage: systemImage)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)

                TextField(placeholder, text: $text, axis: axis)
                    .font(.body.weight(.semibold))
            }
        }
        .modernFieldBackground()
    }
}

private struct FieldIcon: View {
    let systemImage: String

    var body: some View {
        Image(systemName: systemImage)
            .font(.subheadline.weight(.bold))
            .foregroundStyle(AppTheme.ColorToken.primary)
            .frame(width: 36, height: 36)
            .background(AppTheme.ColorToken.primarySoft)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))
    }
}

private extension View {
    func modernFieldBackground() -> some View {
        padding(AppTheme.Spacing.medium)
            .background(Color(uiColor: .secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                    .stroke(AppTheme.ColorToken.border, lineWidth: 1)
            )
    }
}

#Preview {
    NavigationStack {
        AddDocumentView()
            .environment(MockSubscriptionService(state: .init(plan: .pro, documentCount: 2, freeDocumentLimit: 5)))
            .modelContainer(for: WalletDocument.self, inMemory: true)
    }
}
