import SwiftUI

enum MembershipPlan: String {
    case free = "Free"
    case pro = "Pro"

    var color: Color {
        switch self {
        case .free:
            AppTheme.ColorToken.primary
        case .pro:
            AppTheme.ColorToken.pro
        }
    }

    var systemImage: String {
        switch self {
        case .free:
            "person.crop.circle"
        case .pro:
            "crown.fill"
        }
    }
}

struct PlanBadge: View {
    let plan: MembershipPlan

    var body: some View {
        Label(plan.rawValue, systemImage: plan.systemImage)
            .font(.subheadline.weight(.bold))
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .foregroundStyle(plan.color)
            .background(plan.color.opacity(0.12))
            .clipShape(Capsule())
            .accessibilityLabel("\(plan.rawValue) plan")
    }
}

#Preview {
    HStack {
        PlanBadge(plan: .free)
        PlanBadge(plan: .pro)
    }
    .padding()
}

