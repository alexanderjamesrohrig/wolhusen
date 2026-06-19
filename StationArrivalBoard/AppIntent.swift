//
//  AppIntent.swift
//  StationArrivalBoard
//
//  Created by Alexander Rohrig on 11/13/25.
//

import WidgetKit
import AppIntents

struct ConfigurationAppIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource { "Station Arrivals" }
    static var description: IntentDescription { "View upcoming train arrivals for a selected station." }

    // An example configurable parameter.
    @Parameter(title: "Station", default: "World Trade Center")
    var station: String
}
