//
//  Color+.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 11/15/25.
//

import SwiftUI

extension Color {
    init?(hex: String) {
        var sanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        sanitized = sanitized.replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        var r: CGFloat = 0
        var g: CGFloat = 0
        var b: CGFloat = 0
        let a: CGFloat = 1.0
        let length = sanitized.count
        guard length == 6 else {
            return nil
        }
        guard Scanner(string: sanitized).scanHexInt64(&rgb) else {
            return nil
        }
        r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        b = CGFloat(rgb & 0x0000FF) / 255.0
        self.init(red: r, green: g, blue: b, opacity: a)
    }
}
