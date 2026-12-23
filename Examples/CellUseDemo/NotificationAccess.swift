import UserNotifications

enum NotificationAccess {
    /// Asks once while Skydive is in the foreground, then reports the saved
    /// choice. Callers must keep working when notifications are declined.
    static func request() async -> Bool {
        let center = UNUserNotificationCenter.current()
        if await center.notificationSettings().authorizationStatus == .notDetermined {
            _ = try? await center.requestAuthorization(options:[.alert,.sound])
        }
        return await allowed()
    }

    static func allowed() async -> Bool {
        let status = await UNUserNotificationCenter.current().notificationSettings().authorizationStatus
        return status == .authorized || status == .provisional
    }
}
