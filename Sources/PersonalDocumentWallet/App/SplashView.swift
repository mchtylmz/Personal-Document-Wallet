import SwiftUI

struct SplashView: View {
    @State private var isAssembled = false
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

            AnimatedSplashLogoMark(size: 190, isAssembled: isAssembled, isExiting: isExiting)
                .padding(AppTheme.Spacing.xLarge)
        }
        .onAppear {
            Task {
                try? await Task.sleep(for: .milliseconds(120))

                withAnimation(.spring(response: 0.74, dampingFraction: 0.78)) {
                    isAssembled = true
                }

                try? await Task.sleep(for: .milliseconds(980))

                withAnimation(.spring(response: 0.58, dampingFraction: 0.84)) {
                    isExiting = true
                }
            }
        }
    }
}

private struct AnimatedSplashLogoMark: View {
    let size: CGFloat
    let isAssembled: Bool
    let isExiting: Bool

    var body: some View {
        ZStack {
            backgroundLayer
                .layerMotion(
                    isAssembled: isAssembled,
                    isExiting: isExiting,
                    startOffset: CGSize(width: 0, height: 18),
                    exitOffset: CGSize(width: 0, height: -30),
                    startScale: 0.88,
                    exitScale: 0.9,
                    startRotation: -5,
                    exitRotation: 6
                )

            documentShadowLayer
                .layerMotion(
                    isAssembled: isAssembled,
                    isExiting: isExiting,
                    startOffset: CGSize(width: 24, height: 22),
                    exitOffset: CGSize(width: -22, height: 18),
                    startScale: 0.82,
                    exitScale: 0.78,
                    startRotation: 7,
                    exitRotation: -10
                )

            documentLayer
                .layerMotion(
                    isAssembled: isAssembled,
                    isExiting: isExiting,
                    startOffset: CGSize(width: -26, height: 18),
                    exitOffset: CGSize(width: 26, height: -18),
                    startScale: 0.84,
                    exitScale: 0.76,
                    startRotation: -8,
                    exitRotation: 12
                )

            textLinesLayer
                .layerMotion(
                    isAssembled: isAssembled,
                    isExiting: isExiting,
                    startOffset: CGSize(width: -44, height: -4),
                    exitOffset: CGSize(width: -34, height: -22),
                    startScale: 0.78,
                    exitScale: 0.62,
                    startRotation: 0,
                    exitRotation: -7
                )

            walletLayer
                .layerMotion(
                    isAssembled: isAssembled,
                    isExiting: isExiting,
                    startOffset: CGSize(width: 30, height: 42),
                    exitOffset: CGSize(width: 38, height: 34),
                    startScale: 0.8,
                    exitScale: 0.7,
                    startRotation: 5,
                    exitRotation: 10
                )

            checkLayer
                .layerMotion(
                    isAssembled: isAssembled,
                    isExiting: isExiting,
                    startOffset: CGSize(width: 44, height: -42),
                    exitOffset: CGSize(width: 48, height: -46),
                    startScale: 0.42,
                    exitScale: 0.36,
                    startRotation: 16,
                    exitRotation: 24
                )
        }
        .frame(width: size, height: size)
        .shadow(
            color: AppTheme.ColorToken.primary.opacity(isExiting ? 0 : 0.16),
            radius: isAssembled ? 26 : 10,
            x: 0,
            y: isAssembled ? 18 : 8
        )
        .accessibilityLabel("Personal Document Wallet animated logo")
    }

    private var backgroundLayer: some View {
        RoundedRectangle(cornerRadius: size * 0.22, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [
                        Color(red: 0.94, green: 0.985, blue: 1.0),
                        Color(red: 0.80, green: 0.91, blue: 1.0)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay(alignment: .topTrailing) {
                Circle()
                    .fill(.white.opacity(0.42))
                    .frame(width: size * 0.26, height: size * 0.26)
                    .offset(x: -size * 0.1, y: size * 0.07)
            }
            .overlay(alignment: .bottomLeading) {
                Circle()
                    .fill(.white.opacity(0.34))
                    .frame(width: size * 0.32, height: size * 0.32)
                    .offset(x: size * 0.04, y: -size * 0.02)
            }
    }

    private var documentShadowLayer: some View {
        RoundedRectangle(cornerRadius: size * 0.13, style: .continuous)
            .fill(AppTheme.ColorToken.primary.opacity(0.18))
            .frame(width: size * 0.58, height: size * 0.52)
            .offset(x: size * 0.03, y: size * 0.05)
            .blur(radius: size * 0.018)
    }

    private var documentLayer: some View {
        RoundedRectangle(cornerRadius: size * 0.13, style: .continuous)
            .fill(.white)
            .frame(width: size * 0.6, height: size * 0.54)
            .overlay {
                RoundedRectangle(cornerRadius: size * 0.13, style: .continuous)
                    .stroke(AppTheme.ColorToken.border, lineWidth: max(1, size * 0.012))
            }
    }

    private var textLinesLayer: some View {
        VStack(alignment: .leading, spacing: size * 0.055) {
            Capsule()
                .fill(AppTheme.ColorToken.primary)
                .frame(width: size * 0.35, height: size * 0.055)

            Capsule()
                .fill(Color(red: 0.78, green: 0.85, blue: 0.94))
                .frame(width: size * 0.42, height: size * 0.038)

            Capsule()
                .fill(Color(red: 0.86, green: 0.90, blue: 0.96))
                .frame(width: size * 0.3, height: size * 0.038)
        }
        .offset(x: -size * 0.08, y: -size * 0.08)
    }

    private var walletLayer: some View {
        RoundedRectangle(cornerRadius: size * 0.07, style: .continuous)
            .fill(AppTheme.ColorToken.primary)
            .frame(width: size * 0.6, height: size * 0.15)
            .offset(y: size * 0.2)
            .overlay(alignment: .trailing) {
                Circle()
                    .fill(AppTheme.ColorToken.warning)
                    .frame(width: size * 0.095, height: size * 0.095)
                    .overlay {
                        Circle()
                            .fill(.white.opacity(0.9))
                            .frame(width: size * 0.04, height: size * 0.04)
                    }
                    .offset(x: -size * 0.12, y: size * 0.2)
            }
    }

    private var checkLayer: some View {
        Circle()
            .fill(AppTheme.ColorToken.success)
            .frame(width: size * 0.18, height: size * 0.18)
            .overlay {
                Image(systemName: "checkmark")
                    .font(.system(size: size * 0.09, weight: .black))
                    .foregroundStyle(.white)
            }
            .offset(x: size * 0.2, y: -size * 0.2)
    }
}

private extension View {
    func layerMotion(
        isAssembled: Bool,
        isExiting: Bool,
        startOffset: CGSize,
        exitOffset: CGSize,
        startScale: CGFloat,
        exitScale: CGFloat,
        startRotation: Double,
        exitRotation: Double
    ) -> some View {
        let offset = isExiting ? exitOffset : (isAssembled ? .zero : startOffset)
        let scale = isExiting ? exitScale : (isAssembled ? 1 : startScale)
        let rotation = isExiting ? exitRotation : (isAssembled ? 0 : startRotation)
        let opacity = isExiting ? 0.0 : (isAssembled ? 1.0 : 0.0)

        return self
            .scaleEffect(scale)
            .rotationEffect(.degrees(rotation))
            .opacity(opacity)
            .offset(offset)
    }
}

#Preview {
    SplashView()
}
