//
//  Destination.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 11/13/25.
//

import Foundation

struct Destination: Identifiable {
    let id: UUID = UUID()
    let terminus: Station
    let toArrival: Int
    let lineColor: String
    let headsign: String
    let lastUpdated: String
    let message: String
    
    var lastUpdatedDate: Date? {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [
            .withInternetDateTime,
            .withColonSeparatorInTime,
            .withFractionalSeconds,
            .withColonSeparatorInTimeZone
        ]
        return formatter.date(from: lastUpdated)
    }
    
    static let preview = Destination(
        terminus: .wtc,
        toArrival: 154,
        lineColor: "65C100",
        headsign: "World Trade Center",
        lastUpdated: "2025-11-13T08:47:46.864083-05:00",
        message: ""
    )
}
