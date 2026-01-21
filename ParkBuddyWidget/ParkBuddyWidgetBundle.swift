//
//  ParkBuddyWidgetBundle.swift
//  ParkBuddyWidget
//
//  Created by Semih Erikli on 07.06.25.
//

import WidgetKit
import SwiftUI

@main
struct ParkBuddyWidgetBundle: WidgetBundle {
    var body: some Widget {
        ParkBuddyWidget()
        ParkBuddyWidgetControl()
        ParkBuddyLiveActivity()
    }
}
