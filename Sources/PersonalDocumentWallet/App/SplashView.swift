import SwiftUI

struct SplashView: View {
    @State private var isAnimated = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    AppTheme.ColorToken.screenBackground,
                    AppTheme.ColorToken.primarySoft,
                    Color.white
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: AppTheme.Spacing.xLarge) {
                AppLogoMark(size: 124)
                    .scaleEffect(isAnimated ? 1 : 0.82)
                    .rotationEffect(.degrees(isAnimated ? 0 : -5))
                    .opacity(isAnimated ? 1 : 0)
                    .shadow(
                        color: AppTheme.ColorToken.primary.opacity(0.14),
                        radius: 24,
                        x: 0,
                        y: 18
                    )

                VStack(spacing: AppTheme.Spacing.small) {
                    Text(AppInfo.displayName)
                        .font(.title.bold())
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .multilineTextAlignment(.center)

                    Text("Your documents, dates, and reminders in one calm place.")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .opacity(isAnimated ? 1 : 0)
                .offset(y: isAnimated ? 0 : 14)

                HStack(spacing: AppTheme.Spacing.small) {
                    ForEach(0..<3, id: \.self) { index in
                        Circle()
                            .fill(AppTheme.ColorToken.primary.opacity(0.62))
                            .frame(width: 7, height: 7)
                            .scaleEffect(isAnimated ? 1 : 0.45)
                            .animation(
                                .easeInOut(duration: 0.82)
                                    .repeatForever(autoreverses: true)
                                    .delay(Double(index) * 0.16),
                                value: isAnimated
                            )
                    }
                }
                .opacity(isAnimated ? 1 : 0)
                .padding(.top, AppTheme.Spacing.small)
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .onAppear {
            withAnimation(.spring(response: 0.72, dampingFraction: 0.78)) {
                isAnimated = true
            }
        }
    }
}

#Preview {
    SplashView()
}
