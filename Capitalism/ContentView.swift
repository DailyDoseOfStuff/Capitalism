//
//  ContentView.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/9/26.
//

import SwiftUI

struct ContentView: View {

    @State private var enemies: [enemy] = []
    @State private var hasSpawnedEnemies = false

    private let minigun = Minigun(fireRate: 0.1, damage: 1, cooldown: 0)
    private let updateInterval = 0.1
    private let fieldSize = CGSize(width: 370, height: 400)

    private func spawnEnemy(level: Int, radius: CGFloat = 20) {
        let minX = radius
        let minY = radius + 16
        let maxX = fieldSize.width - minX
        let maxY = fieldSize.height - minY

        guard maxX > minX, maxY > minY else { return }

        let randomPosition = CGPoint(
            x: CGFloat.random(in: minX...maxX),
            y: CGFloat.random(in: minY...maxY)
        )

        enemies.append(
            enemy(level: level, position: randomPosition, radius: radius)
        )
    }

    var body: some View {
        VStack {
            TabView {
                Tab("Battle", systemImage: "") {
                    ZStack {
                        ForEach(enemies.filter { !$0.dead }) { target in
                            EnemyView(bob: target)
                                .position(target.position)
                        }
                    }
                    .frame(width: fieldSize.width, height: fieldSize.height)
                    .border(.black, width: 2)
                    .clipped()
                    .onAppear {
                        guard !hasSpawnedEnemies else { return }
                        hasSpawnedEnemies = true
                        for _ in 0..<5 {
                            spawnEnemy(level: Int.random(in: 1...4))
                        }
                    }
                    .frame(height: 400)
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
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
