//
//  ContentView.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/9/26.
//

import SwiftUI

struct ContentView: View {

    @State var counter = 1
    @State private var enemies: [enemy] = [
        enemy(level: 1),
        enemy(level: 2),
        enemy(level: 3),
        enemy(level: 4)
    ]
    private let minigun = Minigun(fireRate: 0.1, damage: 1, cooldown: 0)
    private let updateInterval = 0.1

    var body: some View {
        VStack {
            ZStack {
                VStack {
                    ForEach(enemies) { target in
                        if !target.dead {
                            EnemyView(bob: target)
                        }
                    }
                }
            }
            .frame(height: 400)
            .frame(maxWidth: .infinity)
            .background(Color.blue)

            TabView {
                Tab("Battle", systemImage: "") {
                    Text("bat")
                }
                Tab("Weapons", systemImage: "") {
                    Text("wep")
                }
                Tab("Upgrades", systemImage: "") {
                    Text("upg")
                }
                Tab("Settings", systemImage: "") {
                    Text("set")
                }
            }
        }
        .task {
            while !Task.isCancelled {
                minigun.minigun(enemyArray: &enemies, deltaTime: updateInterval)
                print("hp: \(enemies[3].hp)")
                //counter += 1
                try? await Task.sleep(for: .seconds(updateInterval))
            }
        }
    }
}

#Preview {
    ContentView()
}
