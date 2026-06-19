//
//  HeadsignView.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 11/13/25.
//

import SwiftUI

struct HeadsignView: View {
    
    let destination: String
    let color: String
    
    var body: some View {
        Text(destination)
            .fontDesign(.rounded)
            .fontWeight(.bold)
            .foregroundStyle(Color(hex: color) ?? .pathBlue)
        
    }
}

#Preview {
    HeadsignView(destination: "Preview", color: "65C100")
}
