import Foundation

struct NotificationSettingsViewModel {
    let isPro: Bool

    var reminderSummary: String {
        isPro ? "Mock Pro can preview more reminder windows." : "Free reminder behavior stays simple while advanced reminders remain Pro candidates."
    }

    var permissionSummary: String {
        "UserNotifications permission and scheduling will be implemented later; these switches only preview preferences."
    }
}
