//
//  MinigunView.swift
//  Capitalism
//
//  Created by ALVIN WEI on 12/14/26.
//

import SwiftUI

struct MinigunView: View {
    var body: some View {
        ZStack{
            Circle()
                .fill(Color(hue: 0, saturation: 1, brightness: 0, opacity: 1))
                .stroke(Color(hue: 0, saturation: 0, brightness: 0.7), lineWidth: 5)
                .frame(width: 10)
            Circle()
                .fill(Color(white: 0, opacity: 0))
                .stroke(Color(hue: 0, saturation: 0, brightness: 0.4), lineWidth: 1)
                .frame(width: 7)
        }
    }
}

#Preview {
    MinigunView()
}
