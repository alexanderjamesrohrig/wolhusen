//
//  WidgetProvider.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 6/9/26.
//

import WidgetKit

struct StationArrivalsProvider: AppIntentTimelineProvider {
    typealias Entry = StationArrivalsEntry
    typealias Intent = ConfigurationAppIntent
    
    func placeholder(in context: Context) -> StationArrivalsEntry {
        StationArrivalsEntry(
            name: "Placeholder",
            message: "",
            date: Date.now)
    }
    
    func snapshot(
        for configuration: Intent,
        in context: Context
    ) async -> StationArrivalsEntry {
        StationArrivalsEntry(name: "Snapshot",
                    message: "",
                    date: Date.now)
    }
    
    func timeline(
        for configuration: Intent,
        in context: Context
    ) async -> Timeline<StationArrivalsEntry> {
        //TODO: Get arrival board
        return .init(entries: [], policy: .never)
    }
}
