//
//  StationArrivalsEntry.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 6/9/26.
//

import WidgetKit

struct StationArrivalsEntry: TimelineEntry {
    let headsign: String
    let status: String
    let date: Date
    let color: String
    
    var direction: String { headsign }
    var arrivalDate: Date { date }
    
    static let placeholder: StationArrivalsEntry = .init(
        headsign: "Placeholder",
        status: "",
        date: Date.now.addingTimeInterval(600),
        color: "65C100")
    
    static let snapshot: StationArrivalsEntry = .init(
        headsign: "Snapshot",
        status: "",
        date: Date.now.addingTimeInterval(300),
        color: "65C100")
}
