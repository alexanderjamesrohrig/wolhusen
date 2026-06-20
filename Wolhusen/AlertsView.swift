//
//  AlertsView.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 6/19/26.
//

import SwiftUI

struct AlertsView: View {
    let alerts: PATHAlerts
    
    var body: some View {
        List {
            ForEach(alerts) { alert in
                VStack(alignment: .leading, spacing: 20) {
                    Text(alert.title)
                        .font(.headline)
                    
                    Text(alert.message)
                    
                    Text(alert.date)
                        .font(.caption)
                }
            }
        }
    }
}

#Preview {
    AlertsView(alerts: PATHAlert.preview)
}
