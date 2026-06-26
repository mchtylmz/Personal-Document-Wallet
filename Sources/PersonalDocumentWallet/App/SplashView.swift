import SwiftUI

struct SplashView: View {
    @State private var hasEntered = false
    @State private var isExiting = false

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

            AppLogoMark(size: 138)
                .scaleEffect(isExiting ? 0.72 : (hasEntered ? 1 : 0.76))
                .rotationEffect(.degrees(isExiting ? 8 : (hasEntered ? 0 : -7)))
                .opacity(isExiting ? 0 : (hasEntered ? 1 : 0))
                .offset(y: isExiting ? -34 : (hasEntered ? 0 : 18))
                .shadow(
                    color: AppTheme.ColorToken.primary.opacity(isExiting ? 0 : 0.16),
                    radius: 26,
                    x: 0,
                    y: 18
                )
                .padding(AppTheme.Spacing.xLarge)
        }
        .onAppear {
            withAnimation(.spring(response: 0.72, dampingFraction: 0.78)) {
                hasEntered = true
            }

            Task {
                try? await Task.sleep(for: .milliseconds(1180))

                withAnimation(.easeInOut(duration: 0.36)) {
                    isExiting = true
                }
            }
        }
    }
}

#Preview {
    SplashView()
}
