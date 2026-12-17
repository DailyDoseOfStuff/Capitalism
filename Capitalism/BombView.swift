//
//  BombView.swift
//  Capitalism
//
//  Created by Alvin Wei on 12/13/26.
//

import SwiftUI

struct BombView: View {
    var radius: Double
    var body: some View {
        ZStack{
            Circle()
                .fill(Color(hue: 0.115, saturation: 1, brightness: 1, opacity: 0.5))
                .stroke(Color(hue: 0.115, saturation: 1, brightness: 1), lineWidth: 3)
                .frame(width: radius * 2)
            
            Circle()
                .fill(Color(hue: 0.055, saturation: 1, brightness: 1, opacity: 0.5))
                .stroke(Color(hue: 0.055, saturation: 1, brightness: 1), lineWidth: 3)
                .frame(width: radius)
            
            Circle()
                .fill(Color(hue: 0.015, saturation: 1, brightness: 1, opacity: 0.5))
                .stroke(Color(hue: 0.015, saturation: 1, brightness: 1), lineWidth: 3)
                .frame(width: radius/2)
        }
    }
}

#Preview {
    BombView(radius: 150.0)
}
