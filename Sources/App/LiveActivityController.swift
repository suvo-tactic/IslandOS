import ActivityKit
import Combine
import Foundation

@MainActor
final class LiveActivityController: ObservableObject {
    @Published private(set) var isRunning = false
    private var activity: Activity<IslandOSActivityAttributes>?

    func startFocusSession(minutes: Int = 25) {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }
        let endDate = Date().addingTimeInterval(TimeInterval(minutes * 60))
        let attributes = IslandOSActivityAttributes(sessionName: "Focus session")
        let state = IslandOSActivityAttributes.ContentState(title: "Stay focused", endDate: endDate)
        let content = ActivityContent(state: state, staleDate: endDate)
        do {
            activity = try Activity.request(attributes: attributes, content: content, pushType: nil)
            isRunning = true
        } catch {
            isRunning = false
        }
    }

    func endSession() {
        guard let activity else { return }
        Task {
            await activity.end(nil, dismissalPolicy: .immediate)
            self.activity = nil
            self.isRunning = false
        }
    }
}
