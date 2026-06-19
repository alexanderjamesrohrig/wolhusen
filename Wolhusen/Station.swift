//
//  Station.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 11/13/25.
//

enum Station {
    case nwk
    case new
    case wtc
    case har
    case jsq
    case grv
    case exp
    case hob
    case chr
    case s09
    case s14
    case s23
    case s33
    
    var displayName: String {
        switch self {
        case .nwk:
            "Newark-Penn Station"
        case .new:
            "Newport"
        case .wtc:
            "World Trade Center"
        case .har:
            "Harrison"
        case .jsq:
            "Journal Square"
        case .grv:
            "Grove St"
        case .exp:
            "Exchange Place"
        case .hob:
            "Hoboken"
        case .chr:
            "Christopher St"
        case .s09:
            "9 St"
        case .s14:
            "14 St"
        case .s23:
            "23 St"
        case .s33:
            "33 St"
        }
    }
    
    static func from(_ string: String?) -> Station? {
        switch string {
        case "NWK":
            return .nwk
        case "HAR":
            return .har
        case "JSQ":
            return .jsq
        case "GRV":
            return .grv
        case "NEW":
            return .new
        case "EXP":
            return .exp
        case "HOB":
            return .hob
        case "WTC":
            return .wtc
        case "CHR":
            return .chr
        case "09S":
            return .s09
        case "14S":
            return .s14
        case "23S":
            return .s23
        case "33S":
            return .s33
        default:
            return nil
        }
    }
    
    static func direction(from: String) -> String {
        switch from {
        case "ToNY":
            return "New York"
        case "ToNJ":
            return "New Jersey"
        default:
            return from
        }
    }
}
