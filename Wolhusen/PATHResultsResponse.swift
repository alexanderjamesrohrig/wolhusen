//
//  PATHResults.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 11/13/25.
//

struct PATHResultsResponse: Codable {
    struct Result: Codable {
        let consideredStation: String?
        let destinations: [Destination]
    }
    
    struct Destination: Codable {
        let label: String?
        let messages: [Message]
    }
    
    struct Message: Codable {
        let target: String?
        let secondsToArrival: String?
        let arrivalTimeMessage: String?
        let lineColor: String?
        let headSign: String?
        let lastUpdated: String?
    }
    
    let results: [Result]
}
