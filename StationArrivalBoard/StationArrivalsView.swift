//
//  StationArrivalsView.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 6/19/26.
//

import SwiftUI
import WidgetKit

struct StationArrivalsView: View {
    var body: some View {
        Text("Hello, World!")
    }
}

#Preview(as: .systemSmall) {
    StationArrivalsWidget()
} timeline: {
    StationArrivalsEntry(
        name: "Test",
        message: "Test",
        date: Date.distantFuture
    )
}
