//
//  MinigunView.swift
//  Capitalism
//
//  Created by ALVIN WEI on 12/14/26.
//

import SwiftUI

struct MinigunView: View {
    var body: some View {
        Circle()
            .fill(Color(hue: 0, saturation: 1, brightness: 0, opacity: 1))
            .stroke(Color(hue: 0, saturation: 0.5, brightness: 0), lineWidth: 3)
            .frame(width: 5)
    }
}

#Preview {
    MinigunView()
}
