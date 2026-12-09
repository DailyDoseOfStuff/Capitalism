//
//  ContentView.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/9/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            TopHalfView()
                .frame(height: 400)
                .frame(maxWidth: .infinity)
                .background(Color(.blue))
            TabView {
                Tab("Battle", systemImage: "") {
                    Text("bat")
                }
                Tab("Weapons", systemImage: ""){
                    Text("wep")
                }
                Tab("Upgrades", systemImage: ""){
                    Text("upg")
                }
                Tab("Settings", systemImage: ""){
                    Text("set")
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
