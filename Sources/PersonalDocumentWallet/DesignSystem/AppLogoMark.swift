import SwiftUI

struct AppLogoMark: View {
    let size: CGFloat
    var showsShadow = true

    var body: some View {
        ZStack {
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

            RoundedRectangle(cornerRadius: size * 0.13, style: .continuous)
                .fill(AppTheme.ColorToken.primary.opacity(0.18))
                .frame(width: size * 0.58, height: size * 0.52)
                .offset(x: size * 0.03, y: size * 0.05)
                .blur(radius: showsShadow ? size * 0.018 : 0)

            RoundedRectangle(cornerRadius: size * 0.13, style: .continuous)
                .fill(.white)
                .frame(width: size * 0.6, height: size * 0.54)
                .overlay {
                    RoundedRectangle(cornerRadius: size * 0.13, style: .continuous)
                        .stroke(AppTheme.ColorToken.border, lineWidth: max(1, size * 0.012))
                }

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
        .frame(width: size, height: size)
        .accessibilityLabel("Personal Document Wallet logo")
    }
}

#Preview {
    ZStack {
        AppTheme.ColorToken.screenBackground.ignoresSafeArea()
        VStack(spacing: 24) {
            AppLogoMark(size: 120)
            AppLogoMark(size: 64)
        }
    }
}
