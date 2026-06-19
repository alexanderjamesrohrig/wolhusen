//
//  StationArrivalsWidget.swift
//  StationArrivalBoard
//
//  Created by Alexander Rohrig on 11/13/25.
//

import WidgetKit
import SwiftUI

struct StationArrivalsWidget: Widget {
    let kind: String = "StationArrivalBoard"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: kind,
            intent: ConfigurationAppIntent.self,
            provider: StationArrivalsProvider()) { entry in
                StationArrivalsView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
    }
}
