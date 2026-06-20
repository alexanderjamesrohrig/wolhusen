//
//  PATHAlertsResponse.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 6/19/26.
//

struct PATHAlertResponse: Codable {
    let ebid: Int?
    let ebmid: Int?
    let messageid: Int
    let SentDate: String?
    let Subject: String?
    let SentMessage: String?
    let TemplateName: String?
}
