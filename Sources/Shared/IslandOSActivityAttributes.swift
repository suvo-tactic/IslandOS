import ActivityKit
import Foundation

public struct IslandOSActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        public var title: String
        public var endDate: Date

        public init(title: String, endDate: Date) {
            self.title = title
            self.endDate = endDate
        }
    }

    public var sessionName: String

    public init(sessionName: String) {
        self.sessionName = sessionName
    }
}
