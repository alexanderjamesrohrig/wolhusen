//
//  DestinationView.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 11/13/25.
//

import SwiftUI

struct DestinationView: View {
    let destination: Destination
    
    var projectedArrivalDate: Date? {
        guard let lastUpdated = destination.lastUpdatedDate else {
            return nil
        }
        return Calendar.autoupdatingCurrent.date(
            byAdding: .second,
            value: destination.toArrival,
            to: lastUpdated)
    }
    
    var body: some View {
        HStack {
            HeadsignView(destination: destination.headsign,
                         color: destination.lineColor)
            
            Spacer()
            
            VStack(alignment: .trailing) {
                if let projectedArrivalDate {
                    if projectedArrivalDate < Date.now {
                        Text("Overdue")
                            .foregroundStyle(Color.orange)
                    } else {
                        Text(projectedArrivalDate, style: .relative)
                            .monospacedDigit()
                        
                        if !destination.message.contains("min") {
                            Text(destination.message)
                        }
                    }
                } else {
                    Text(destination.message)
                }
            }
        }
    }
}

#Preview {
    DestinationView(destination: Destination.preview)
}
