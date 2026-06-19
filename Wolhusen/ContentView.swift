//
//  ContentView.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 11/13/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    let pathService = PATHService()
    
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    @State private var lastUpdated: Date? = nil
    @State private var pathBoard: PATHBoard? = nil

    var body: some View {
        NavigationStack {
            List {
                if let pathBoard {
                    ForEach(pathBoard.stations) { station in
                        Section(station.code.displayName) {
                            ForEach(station.arrivals) { arrival in
                                DestinationView(destination: arrival)
                            }
                        }
                    }
                } else {
                    ContentUnavailableView("Arrival times not available",
                                           image: "train.side.front.car")
                }
            }
            .navigationTitle("PATH")
            .refreshable {
                refreshData()
            }
            .toolbar {
                ToolbarItem {
                    Button {
                        refreshData()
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
    #endif
            }
        }
        .onAppear {
            refreshData()
        }
    }
    
    private func refreshData() {
        Task {
            let arrivals = await pathService.arrivals()
            if let arrivals {
                lastUpdated = Date.now
                pathBoard = arrivals
            }
        }
    }

    private func addItem() {
        withAnimation {
            let newItem = Item(timestamp: Date())
            modelContext.insert(newItem)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
