//
//  PATHAlert.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 6/19/26.
//

typealias PATHAlerts = [PATHAlert]

struct PATHAlert: Identifiable {
    let id: Int
    let date: String
    let title: String
    let message: String
    let thread: Int
    
    static let preview: PATHAlerts = [
        PATHAlert(id: 1,
                  date: "06/19/2026",
                  title: "PATHAlert Update: Signal Problems",
                  message: "11:30 AM: JSQ-33, HOB-33 delays continue. We are working to resolve a signal problem between HOB, CHRS St. NJT rail is cross honoring PATH at HOB, NWK, NYPS as well as the #126 bus at HOB.",
                  thread: 1)
    ]
}

