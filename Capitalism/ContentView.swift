//
//  ContentView.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/9/26.
//

import SwiftUI

struct ContentView: View {

  //  @State private var enemies: [enemy] = []
    @State private var hasSpawnedEnemies = false
    @State private var bombEffects: [[Double]] = []
    @State private var manager = waveManager(enemiesArray: [])

    private let minigun = Minigun(fireRate: 0.1, damage: 1, cooldown: 0)
    private let bomb = Bomb(
        radius: 80,
        damage: 1,
        firerate: 2,
        cooldown: 0,
        explosionDuration: 0.5
    )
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

        manager.enemiesArray.append(
            enemy(
                level: level,
                position: randomPosition,
                radius: radius,
                wave: manager.currentWave
            )
        )
    }
    
    private func spawnWave(for wave: Int) {
        manager.enemiesArray.removeAll()

        let count = 5 + wave * 5
        let maxLevel = min(4, 1 + (wave - 1) / 2)

        for _ in 0..<count {
            spawnEnemy(level: Int.random(in: 1...maxLevel))
        }
    }

    private func restartGame() {
        bombEffects.removeAll()
        manager.reset()
        spawnWave(for: manager.currentWave)
        manager.start()
    }
    
    //every tick, goes through dmg done and adds money. 
    @MainActor
    private func processGameTick() async {
        var moneyEarned = 0
        for i in manager.enemiesArray.indices {
            moneyEarned += manager.enemiesArray[i].applyDamage()
        }
        guard moneyEarned > 0 else { return }

        manager.player.wallet += moneyEarned
        manager.enemiesArray.removeAll { $0.dead }
    }

    var body: some View {
        ZStack {
            VStack {
                TabView {
                    Tab("Battle", systemImage: "") {

                        //show currentWave

                        Text("Time Left: \(manager.timeRemaining)")
                        Text(" Current Wave: \(manager.currentWave)")
                        Text("Money: $\(manager.player.wallet)")

                        ZStack {
                            //shows the alive enemies
                            ForEach(manager.enemiesArray.filter { !$0.dead }) { target in
                                EnemyView(bob: target)
                                    .position(target.position)
                            }

                            //makes bomb effects
                            ForEach(
                                bombEffects.filter { !($0[2] == 0.0) },
                                id: \.self
                            ) { coordinate in
                                BombView(radius: bomb.radius)
                                    .position(
                                        x: CGFloat(coordinate[0]),
                                        y: CGFloat(coordinate[1])
                                    )
                            }
                        }
                        .frame(width: fieldSize.width, height: fieldSize.height)
                        .border(.black, width: 2)
                        .clipped()
                        .onAppear {
                            guard !hasSpawnedEnemies else { return }
                            hasSpawnedEnemies = true
                            spawnWave(for: manager.currentWave)
                            manager.start()
                        }
                        .frame(height: 400)
                 
                        .frame(maxWidth: .infinity)
                        //.background(Color.blue)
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

            if manager.isGameOver {
                Color.black.opacity(0.6)
                    .ignoresSafeArea()

                VStack(spacing: 16) {
                    Text("Game Over")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.white)

                    Text("Wave Reached: \(manager.currentWave)")
                        .foregroundStyle(.white)

                    Text("Highest Wave: \(manager.player.highestRound)")
                        .foregroundStyle(.white)

                    Button("Restart") {
                        restartGame()
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(32)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
            }
        }
        .onChange(of: manager.currentWave) { _, newWave in
            spawnWave(for: newWave)
        }
        .task {
            while !Task.isCancelled {
                if !manager.isGameOver {
                    //weapon functions
                    minigun.minigun(enemyArray: &manager.enemiesArray, deltaTime: updateInterval)
                    let bombCoord = bomb.bomb(
                        enemyArray: &manager.enemiesArray,
                        deltaTime: updateInterval
                    )
                    if bombCoord[0] != -1 && bombCoord[1] != -1 {
                        bombEffects.append(bombCoord)
                    }
                    await processGameTick()

                    //bomb effect duration countdown
                    for i in 0..<bombEffects.count {
                        bombEffects[i][2] = max(
                            bombEffects[i][2] - updateInterval,
                            0
                        )
                    }
                }

                try? await Task.sleep(for: .seconds(updateInterval))
            }
        }
    }
}

#Preview {
    ContentView()
}
