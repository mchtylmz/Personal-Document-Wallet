import SwiftUI

enum DocumentStatus: String {
    case valid = "Valid"
    case expiringSoon = "Expiring Soon"
    case expired = "Expired"
    case secure = "Secure"
    case pro = "Pro"

    var systemImage: String {
        switch self {
        case .valid:
            "checkmark.circle.fill"
        case .expiringSoon:
            "clock.badge.exclamationmark.fill"
        case .expired:
            "exclamationmark.triangle.fill"
        case .secure:
            "lock.shield.fill"
        case .pro:
            "sparkles"
        }
    }

    var color: Color {
        switch self {
        case .valid:
            AppTheme.ColorToken.success
        case .expiringSoon:
            AppTheme.ColorToken.warning
        case .expired:
            AppTheme.ColorToken.danger
        case .secure:
            AppTheme.ColorToken.primary
        case .pro:
            AppTheme.ColorToken.pro
        }
    }
}

struct StatusBadge: View {
    let status: DocumentStatus

    var body: some View {
        Label(status.rawValue, systemImage: status.systemImage)
            .font(.caption.weight(.semibold))
            .lineLimit(1)
            .minimumScaleFactor(0.85)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .foregroundStyle(status.color)
            .background(status.color.opacity(0.12))
            .clipShape(Capsule())
            .accessibilityLabel(status.rawValue)
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 12) {
        StatusBadge(status: .valid)
        StatusBadge(status: .expiringSoon)
        StatusBadge(status: .expired)
        StatusBadge(status: .secure)
        StatusBadge(status: .pro)
    }
    .padding()
}

