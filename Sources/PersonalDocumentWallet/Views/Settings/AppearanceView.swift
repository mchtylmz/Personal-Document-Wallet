import SwiftUI

struct AppearanceView: View {
    @Environment(AppearanceSettings.self) private var appearance

    var body: some View {
        @Bindable var appearance = appearance

        Form {
            Section("Theme") {
                Picker("Mode", selection: $appearance.mode) {
                    ForEach(AppearanceMode.allCases) { mode in
                        Text(mode.title)
                            .tag(mode)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section("Main Color") {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 96), spacing: AppTheme.Spacing.medium)], spacing: AppTheme.Spacing.medium) {
                    ForEach(AccentColorOption.allCases) { option in
                        accentButton(option)
                    }
                }
                .padding(.vertical, AppTheme.Spacing.small)
            }

            Section("Font Size") {
                Picker("Font Size", selection: $appearance.fontSize) {
                    ForEach(FontSizeOption.allCases) { option in
                        Text(option.title)
                            .tag(option)
                    }
                }
                .pickerStyle(.segmented)

                Text("Document Wallet will scale core screens for this user.")
                    .font(.footnote)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
            }
        }
        .navigationTitle("Appearance")
        .scrollContentBackground(.hidden)
        .background(AppTheme.ColorToken.screenBackground)
    }

    private func accentButton(_ option: AccentColorOption) -> some View {
        @Bindable var appearance = appearance
        let isSelected = appearance.accentColor == option

        return Button {
            appearance.accentColor = option
        } label: {
            VStack(spacing: AppTheme.Spacing.small) {
                Circle()
                    .fill(option.color)
                    .frame(width: 30, height: 30)
                    .overlay {
                        if isSelected {
                            Image(systemName: "checkmark")
                                .font(.caption.bold())
                                .foregroundStyle(.white)
                        }
                    }

                Text(option.title)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(isSelected ? option.color : AppTheme.ColorToken.secondaryText)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, AppTheme.Spacing.medium)
            .background(isSelected ? option.softColor : AppTheme.ColorToken.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous)
                    .stroke(isSelected ? option.color.opacity(0.55) : AppTheme.ColorToken.border, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(option.title) main color")
    }
}

#Preview {
    NavigationStack {
        AppearanceView()
            .environment(AppearanceSettings())
    }
}
