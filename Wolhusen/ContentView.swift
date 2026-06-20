//
//  ContentView.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 11/13/25.
//

import SwiftUI
import SwiftData
import Combine

struct ContentView: View {
    let pathService = PATHService()
    
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    @State private var lastUpdated: Date? = nil
    @State private var pathBoard: PATHBoard? = nil
    @State private var serviceStatus: PATHServiceArrivalsState = .loading
    @State private var alertsStatus: PATHServiceAlertsState = .loading
    @State private var pathAlerts: PATHAlerts = []
    @State private var showAlerts = false

    var body: some View {
        NavigationStack {
            List {
                switch serviceStatus {
                case .loading:
                    ProgressView()
                        .listRowBackground(Color.clear)
                case .error:
                    ContentUnavailableView("Arrival times not available",
                                           image: "train.side.front.car")
                case .loaded:
                    if let pathBoard {
                        ForEach(pathBoard.stations) { station in
                            Section(station.code.displayName) {
                                ForEach(station.arrivals) { arrival in
                                    DestinationView(destination: arrival)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("PATH")
            .refreshable {
                refreshArrivals()
            }
            .sheet(isPresented: $showAlerts) {
                AlertsView(alerts: pathAlerts)
                    .presentationDragIndicator(.visible)
            }
            .toolbar {
                if !pathAlerts.isEmpty {
                    ToolbarItem {
                        Button {
                            showAlerts = true
                        } label: {
                            Image(systemName: "exclamationmark.triangle")
                                .foregroundStyle(Color.orange)
                        }

                    }
                }
                
                ToolbarItem {
                    Button {
                        refreshArrivals()
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
                
#if DEBUG
                ToolbarItem {
                    Button {
                        // TODO: Open DEBUG
                    } label: {
                        Image(systemName: "flag.2.crossed.fill")
                    }
                }
#endif // DEBUG
            }
        }
        .onAppear {
            refreshArrivals()
            refreshAlerts()
        }
        .onReceive(
            Timer.publish(every: 60, on: .main, in: .common).autoconnect()
        ) { _ in
            refreshArrivals()
        }
    }
    
    private func refreshArrivals() {
        Task {
            let arrivals = await pathService.arrivals()
            if let arrivals {
                serviceStatus = .loaded
                lastUpdated = Date.now
                pathBoard = arrivals
            } else {
                serviceStatus = .error
            }
        }
    }
    
    private func refreshAlerts() {
        Task {
            let alerts = await pathService.alerts()
            if let alerts {
                alertsStatus = .loaded
                pathAlerts = alerts
            } else {
                alertsStatus = .error
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}

