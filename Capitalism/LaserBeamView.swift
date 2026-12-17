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
                .foregroundStyle(Color(red: 1, green: 0.682, blue: 0, opacity: 0.5))
            Rectangle()
                .frame(width: 1200, height: CGFloat(width/5))
                .rotationEffect(Angle(radians: rotation))
                .foregroundStyle(Color(red: 0.953, green: 0.976, blue: 0.137, opacity: 0.5))
            Rectangle()
                .frame(width: 1200, height: CGFloat(width/9))
                .rotationEffect(Angle(radians: rotation))
                .foregroundStyle(Color(red: 1, green: 1, blue: 1, opacity: 0.5))
        }
    }
}

#Preview {
    LaserBeamView(width: 20, rotation: -0.15)
}
