import SwiftUI

struct PlaceholderFeatureView: View {
    let title: String
    let systemImage: String
    let message: String

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                Image(systemName: systemImage)
                    .font(.largeTitle)
                    .foregroundStyle(AppTheme.ColorToken.primary)
                    .frame(width: 64, height: 64)
                    .background(AppTheme.ColorToken.primarySoft)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))

                VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                    Text(title)
                        .font(.largeTitle.bold())
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Text(message)
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                EmptyStateView(
                    systemImage: "hammer.fill",
                    title: "Native route is ready",
                    message: "This destination is wired into NavigationStack and will be replaced by the dedicated screen in its planned step."
                )
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle(title)
    }
}

#Preview {
    NavigationStack {
        PlaceholderFeatureView(
            title: "Add Document",
            systemImage: "plus.circle.fill",
            message: "Preview placeholder."
        )
    }
}
