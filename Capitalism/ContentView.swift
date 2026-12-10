//
//  ContentView.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/9/26.
//

import SwiftUI

struct ContentView: View {
    
    @State var enemies: [Any] = [] //this will be enemy array
    
    var minigun = Minigun(fireRate: 0.5, damage: 1, cooldown: 0)
    
    var body: some View {
        VStack {
            ZStack {
                //put all the weapons here
                //minigun
                
                
                
                //notes from gemini
                //Text("Count: \(counter)")
                            //.task {
                                // Runs automatically when the view appears,
                                // and cancels automatically when the view disappears.
                                //while !Task.isCancelled {
                                    //counter += 1
                                    
                                    // Suspends the loop without freezing the UI
                                    //try? await Task.sleep(for: .seconds(1))
                                //}
                            //}
            }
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
        .task {
            while !Task.isCancelled{
                
                minigun.minigun(enemyArray: enemies)
                
                try? await Task.sleep(for: .seconds(0.1))
            }
        }
    }
}

#Preview {
    ContentView()
}
