import Foundation
import ActivityKit

public struct ParkingAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var remainingTime: Int  // in Sekunden
    }

    public var parkedTime: Date
}
