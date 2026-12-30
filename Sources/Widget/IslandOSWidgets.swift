import ActivityKit
import SwiftUI
import WidgetKit

@main
struct IslandOSWidgets: WidgetBundle {
    var body: some Widget {
        IslandOSLiveActivity()
    }
}

struct IslandOSLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: IslandOSActivityAttributes.self) { context in
            HStack(spacing: 14) {
                Image(systemName: "sparkles")
                    .font(.title2)
                    .foregroundStyle(Color(red: 34/255, green: 211/255, blue: 238/255))
                VStack(alignment: .leading, spacing: 4) {
                    Text(context.attributes.sessionName.uppercased())
                        .font(.system(size: 10, weight: .bold)).tracking(1.2)
                    Text(context.state.title).font(.headline)
                }
                Spacer()
                Text(timerInterval: Date.now...context.state.endDate, countsDown: true)
                    .font(.system(.title3, design: .rounded).monospacedDigit().weight(.bold))
                    .foregroundStyle(Color(red: 34/255, green: 211/255, blue: 238/255))
            }
            .padding(16)
            .activityBackgroundTint(Color(red: 15/255, green: 15/255, blue: 30/255))
            .activitySystemActionForegroundColor(.white)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Image(systemName: "sparkles").foregroundStyle(.cyan)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text(timerInterval: Date.now...context.state.endDate, countsDown: true)
                        .font(.system(.headline, design: .rounded).monospacedDigit())
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text(context.state.title).font(.caption).foregroundStyle(.secondary)
                }
            } compactLeading: {
                Image(systemName: "sparkles").foregroundStyle(.cyan)
            } compactTrailing: {
                Text(timerInterval: Date.now...context.state.endDate, countsDown: true)
                    .font(.system(size: 12, weight: .bold, design: .rounded).monospacedDigit())
            } minimal: {
                Image(systemName: "sparkles").foregroundStyle(.cyan)
            }
            .keylineTint(.cyan)
        }
    }
}
