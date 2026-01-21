import ActivityKit
import WidgetKit
import SwiftUI

struct ParkBuddyLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: ParkingAttributes.self) { context in
            VStack {
                Text("Parken gestartet")
                Text("Noch  Sekunden")
            }
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Text("⏱")
                }
                DynamicIslandExpandedRegion(.center) {
                    Text(" Sek")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("🚗")
                }
            } compactLeading: {
                Text("⏱")
            } compactTrailing: {
                Text("d")
            } minimal: {
                Text("🚗")
            }
        }
    }
}
