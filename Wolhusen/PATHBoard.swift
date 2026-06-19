//
//  PATHBoard.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 11/13/25.
//

import OSLog

struct PATHBoard {
    struct BoardStation: Identifiable {
        let code: Station
        let arrivals: [Destination]
        
        var id: Int { code.hashValue }
    }
    
    private let logger = Logger(subsystem: WolhusenApp.subsystem,
                                category: "PATHBoard")
    let stations: [BoardStation]
    
    static private let logger = Logger(subsystem: WolhusenApp.subsystem,
                                       category: "PATHBoard")
    static let preview: PATHBoard = PATHBoard(
        stations: [BoardStation(code: .new, arrivals: [Destination.preview])])
    
    static func from(apiResponse: PATHResultsResponse) -> PATHBoard? {
        var stations: [PATHBoard.BoardStation] = []
        var arrivals: [Destination] = []
        for consideredStation in apiResponse.results {
            logger.debug("Station :- \(consideredStation.consideredStation ?? "nil")")
            arrivals = []
            for destination in consideredStation.destinations {
                for message in destination.messages {
                    if let target = Station.from(message.target ?? ""),
                       let secondsToArrival = Int(message.secondsToArrival ?? ""),
                       let arrivalMessage = message.arrivalTimeMessage,
                       let color = message.lineColor,
                       let headsign = message.headSign,
                       let updated = message.lastUpdated {
                        let arrival = Destination(
                            terminus: target,
                            toArrival: secondsToArrival,
                            lineColor: color,
                            headsign: headsign,
                            lastUpdated: updated,
                            message: arrivalMessage)
                        arrivals.append(arrival)
                    }
                }
            }
            let stationCode = Station.from(consideredStation.consideredStation)
            if let stationCode {
                let station = PATHBoard.BoardStation(code: stationCode,
                                                     arrivals: arrivals)
                stations.append(station)
            }
        }
        logger.debug("Stations :- \(stations.count)")
        return PATHBoard(stations: stations)
    }
}
