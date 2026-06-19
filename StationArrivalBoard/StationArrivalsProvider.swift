//
//  WidgetProvider.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 6/9/26.
//

import WidgetKit
import OSLog

struct StationArrivalsProvider: AppIntentTimelineProvider {
    private let logger = Logger(
        subsystem: "com.alexanderrohrig.wolhusen.stationArrivalsBoard",
        category: "StationArrivalsProvider")
    
    typealias Entry = StationArrivalsEntry
    typealias Intent = ConfigurationAppIntent
    
    func placeholder(in context: Context) -> StationArrivalsEntry {
        StationArrivalsEntry.placeholder
    }
    
    func snapshot(
        for configuration: Intent,
        in context: Context
    ) async -> StationArrivalsEntry {
        StationArrivalsEntry.snapshot
    }
    
    func timeline(
        for configuration: Intent,
        in context: Context
    ) async -> Timeline<StationArrivalsEntry> {
        //TODO: Get arrival board
        return .init(entries: [], policy: .never)
    }
}
