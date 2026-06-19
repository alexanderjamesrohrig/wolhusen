//
//  StationArrivalsView.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 6/19/26.
//

import SwiftUI
import WidgetKit

struct StationArrivalsView: View {
    let entry: StationArrivalsEntry
    
    var body: some View {
        VStack {
            Text("Newport")
                .font(.headline)
            
            Grid {
                GridRow {
                    Circle()
                        .foregroundStyle(Color(hex: "65C100") ?? Color.clear)
                        .frame(maxWidth: 30)
                    
                    Text("World Trade Center")
                    
                    Text("3 min")
                }
                
                GridRow {
                    Circle()
                        .foregroundStyle(Color(hex: "FF9900") ?? Color.clear)
                        .frame(maxWidth: 30)
                    
                    Text("33rd Street")
                    
                    Text("5 min")
                }
            }
            
            Spacer()
            
            HStack {
                Spacer()
                
                Button {
                    //TODO: Refresh data
                } label: {
                    Label("Refresh", systemImage: "arrow.clockwise")
                        .labelStyle(.iconOnly)
                }

            }
        }
    }
}

#Preview(as: .systemMedium) {
    StationArrivalsWidget()
} timeline: {
    StationArrivalsEntry(
        headsign: "World Trade Center",
        status: "",
        date: Date.distantFuture,
        color: "65C100")
}
