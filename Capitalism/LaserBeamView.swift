//
//  LaserBeamView.swift
//  Capitalism
//
//  Created by Alvin Wei on 12/15/26.
//

import SwiftUI

struct LaserBeamView: View {
    var width: Int
    //radians
    var rotation: Double
    var body: some View {
        ZStack{
            Rectangle()
                .frame(width: 1200, height: CGFloat(width))
                .rotationEffect(Angle(radians: rotation))
                .foregroundStyle(Color(red: 1, green: 0, blue: 0, opacity: 0.75))
            Rectangle()
                .frame(width: 1200, height: CGFloat(width/2))
                .rotationEffect(Angle(radians: rotation))
                .foregroundStyle(Color(red: 1, green: 0.5, blue: 0.5, opacity: 0.5))
            Rectangle()
                .frame(width: 1200, height: CGFloat(width/4))
                .rotationEffect(Angle(radians: rotation))
                .foregroundStyle(Color(red: 1, green: 0.75, blue: 0.75, opacity: 0.25))
        }
    }
}

#Preview {
    LaserBeamView(width: 20, rotation: -0.15)
}
