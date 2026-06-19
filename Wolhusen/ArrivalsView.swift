////
////  ArrivalsView.swift
////  Wolhusen
////
////  Created by Alexander Rohrig on 11/13/25.
////
//
//import SwiftUI
//
//struct ArrivalsView: View {
//    @State private var lastUpdated: Date? = nil
//    @State private var pathBoard: [Station: [Destination]]? = nil
//
//    var body: some View {
//        NavigationStack {
//            Form {
//                Section("Newport") {
//                    HeadsignView(destination: "Journal Square", color: "FF9900")
//                    
//                    HeadsignView(destination: "Hoboken", color: "65C100")
//                    
//                    DestinationView(destination: Destination.preview)
//                    
//                    HeadsignView(destination: "33rd Street", color: "FF9900")
//                }
//            }
//            .refreshable {
//                refreshData()
//            }
//        }
//        .navigationTitle("Port Authority Trans-Hudson")
//        .toolbar {
//            if let lastUpdated {
//                ToolbarItem(placement: .status) {
//                    Text("Updated \(lastUpdated.description)")
//                }
//            }
//            
//            ToolbarItem {
//                Button {
//                    refreshData()
//                } label: {
//                    Image(systemName: "arrow.clockwise")
//                }
//            }
//            
//#if DEBUG
//            ToolbarItem {
//                Button {
//                    // TODO: Open DEBUG
//                } label: {
//                    Image(systemName: "flag.2.crossed.fill")
//                }
//            }
//#endif
//        }
//    }
//}
