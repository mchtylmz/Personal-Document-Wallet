import SwiftUI

struct CategoriesPlaceholderView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                    Text("Categories")
                        .font(.largeTitle.bold())
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Text("Category routing is ready for passport, visa, insurance, warranty, subscription, invoice, contract, and other groups.")
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                LazyVGrid(columns: [GridItem(.adaptive(minimum: 140), spacing: AppTheme.Spacing.medium)], spacing: AppTheme.Spacing.medium) {
                    ForEach(DocumentCategory.allCases) { category in
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                            Image(systemName: category.systemImage)
                                .font(.title2)
                                .foregroundStyle(AppTheme.ColorToken.primary)

                            Text(category.rawValue)
                                .font(.headline)
                                .foregroundStyle(AppTheme.ColorToken.primary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(AppTheme.Spacing.large)
                        .background(AppTheme.ColorToken.cardBackground)
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
                        )
                    }
                }
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Categories")
    }
}
