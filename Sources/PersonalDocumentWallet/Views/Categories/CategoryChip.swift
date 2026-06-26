import SwiftUI

struct CategoryChip: View {
    let category: DocumentCategory
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(category.rawValue, systemImage: category.systemImage)
                .font(.subheadline.weight(.semibold))
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .padding(.horizontal, 14)
                .padding(.vertical, 9)
                .foregroundStyle(isSelected ? .white : AppTheme.ColorToken.primary)
                .background(isSelected ? AppTheme.ColorToken.primary : AppTheme.ColorToken.primarySoft)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(category.rawValue)
    }
}
