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
    @State private var minigunEffects: [[Double]] = []
    @State private var laserBeamEffects: [[Double]] = []
    @State private var finalDmgMulti = 1.0
    @State private var ecoMulti = 1.0
    @State private var timeMulti = 1.0
    @State private var enemySizeMulti = 1.0

    private let minigun = Minigun(fireRate: 0.5, damage: 1, cooldown: 0, finalDmgMulti: 1.0)
    private let bomb = Bomb(radius: 80, damage: 1, firerate: 3, cooldown: 0, explosionDuration: 0.5, finalDmgMulti: 1.0)
    private let laserBeam = LaserBeam(width: 50.0, damage: 2, firerate: 2, cooldown: 0, finalDmgMulti: 1.0)
    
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
            Text("Time Left: \(manager.timeRemaining)")
            Text(" Current Wave: \(manager.currentWave)")
            Text("Money: $\(manager.player.wallet)")
            
            TabView {
                Tab("Battle", systemImage: "") {
                    ZStack {
                        //shows the alive enemies
                        ForEach(manager.enemiesArray.filter { !$0.dead }) { target in
                            EnemyView(bob: target, sizeMulti: enemySizeMulti)
                                .position(target.position)
                        }
                        
                        //makes bomb effects
                        ForEach(bombEffects.filter{ !($0[2] == 0.0 || $0[2] == -1.0)}, id: \.self){ coordinate in
                            BombView(radius: bomb.radius)
                                .position(x: CGFloat(coordinate[0]), y: CGFloat(coordinate[1]))
                                .opacity(coordinate[2] * 5)
                        }
                        
                        //makes minigun effects
                        ForEach(minigunEffects.filter{ !($0[2] == 0.0 || $0[2] == -1.0)}, id: \.self){ coordinate in
                            MinigunView()
                                .position(x: CGFloat(coordinate[0]), y: CGFloat(coordinate[1]))
                        }
                        
                        //makes laser beam effects
                        ForEach(laserBeamEffects.filter{ !($0[2] == 0.0 || $0[2] == -1.0)}, id: \.self){ coordinate in
                            LaserBeamView(width: Int(coordinate[3]), rotation: coordinate[4])
                                .position(CGPoint(x: coordinate[0], y: coordinate[1]))
                                .opacity(coordinate[2] * 6)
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
                    VStack{
                        Text("Target settings")
                        HStack{
                            Text("Minigun: ")
                            if minigun.targetStrong{
                                Button("Strong"){
                                    minigun.targetStrong.toggle()
                                    minigun.targetWeak.toggle()
                                }
                                .buttonStyle(.borderedProminent)
                            } else if minigun.targetWeak{
                                Button("Weak"){
                                    minigun.targetWeak.toggle()
                                }
                                .buttonStyle(.borderedProminent)
                            } else {
                                Button("Random"){
                                    minigun.targetStrong.toggle()
                                }
                                .buttonStyle(.borderedProminent)
                            }
                        }
                        HStack{
                            Text("Bomb")
                            if bomb.targetRandomPosition{
                                Button("Random position"){
                                    bomb.targetRandomPosition.toggle()
                                    bomb.targetStrong.toggle()
                                }
                                .buttonStyle(.borderedProminent)
                            } else if bomb.targetStrong{
                                Button("Strong"){
                                    bomb.targetStrong.toggle()
                                }
                                .buttonStyle(.borderedProminent)
                            } else {
                                Button("Weak"){
                                    bomb.targetRandomPosition.toggle()
                                }
                                .buttonStyle(.borderedProminent)
                            }
                        }
                        HStack{
                            Text("Laser beam")
                            if laserBeam.targetRandomAngle{
                                Button("Random angle"){
                                    laserBeam.targetRandomAngle.toggle()
                                    laserBeam.targetHorizontal.toggle()
                                }
                                .buttonStyle(.borderedProminent)
                            } else if laserBeam.targetHorizontal{
                                Button("Horizontal"){
                                    laserBeam.targetHorizontal.toggle()
                                }
                                .buttonStyle(.borderedProminent)
                            } else {
                                Button("Vertical"){
                                    laserBeam.targetRandomAngle.toggle()
                                }
                                .buttonStyle(.borderedProminent)
                            }
                        }
                    }
                }
                Tab("Weapons", systemImage: "") {
                    List(){
                        VStack{
                            Text("minigun upgrades")
                            HStack(alignment: .center){
                                VStack{
                                    Button("damage"){
                                        minigun.damage = minigun.damage + 1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    Text("dmg: \(minigun.damage) -> \(minigun.damage + 1)")
                                }
                                VStack{
                                    Button("firerate"){
                                        minigun.fireRate = minigun.fireRate - 0.1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    .disabled(minigun.fireRate <= 0.15)
                                    if !(minigun.fireRate <= 0.15){
                                        Text("firerate: \(minigun.fireRate.formatted(.number)) -> \((minigun.fireRate - 0.1).formatted(.number))")
                                    } else {
                                        Text("maxed (0.1)")
                                    }
                                }
                            }
                            HStack{
                                VStack{
                                    Button("multishot"){
                                        minigun.multishotAmount = minigun.multishotAmount + 1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    Text("multishot: \(minigun.multishotAmount) -> \(minigun.multishotAmount + 1)")
                                }
                            }
                            Spacer(minLength: 50)
                            Text("bomb upgrades")
                            HStack{
                                VStack{
                                    Button("damage"){
                                        bomb.damage = bomb.damage + 1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    Text("damage: \(bomb.damage) -> \(bomb.damage + 1)")
                                }
                                VStack{
                                    Button("firerate"){
                                        bomb.firerate = bomb.firerate - 0.1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    .disabled(bomb.firerate <= 0.5)
                                    if !(bomb.firerate <= 0.5){
                                        Text("firerate: \(bomb.firerate.formatted(.number)) -> \((bomb.firerate - 0.1).formatted(.number))")
                                    } else {
                                        Text("maxed (0.5)")
                                    }
                                }
                            }
                            HStack{
                                VStack{
                                    Button("multishot"){
                                        bomb.multishotAmount = bomb.multishotAmount + 1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    Text("multishot: \(bomb.multishotAmount) -> \(bomb.multishotAmount + 1)")
                                }
                                VStack{
                                    Button("AOE radius"){
                                        bomb.radius = bomb.radius + 5
                                    }
                                    .buttonStyle(.borderedProminent)
                                    .disabled(bomb.radius >= 200)
                                    if !(bomb.radius >= 200){
                                        Text("range: \(bomb.radius.formatted(.number)) -> \((bomb.radius + 5).formatted(.number))")
                                    } else {
                                        Text("maxed (200)")
                                    }
                                }
                            }
                            Spacer(minLength: 50)
                            Text("laser upgrades")
                            HStack{
                                VStack{
                                    Button("damage"){
                                        laserBeam.damage = laserBeam.damage + 1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    Text("damage: \(laserBeam.damage) -> \(laserBeam.damage + 1)")
                                }
                                VStack{
                                    Button("firerate"){
                                        laserBeam.firerate = laserBeam.firerate - 0.1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    .disabled(laserBeam.firerate <= 0.5)
                                    if !(laserBeam.firerate <= 0.5){
                                        Text("firerate: \(laserBeam.firerate.formatted(.number)) -> \((laserBeam.firerate - 0.1).formatted(.number))")
                                    } else {
                                        Text("maxed (0.5)")
                                    }
                                }
                            }
                            HStack{
                                VStack{
                                    Button("multishot"){
                                        laserBeam.multishotAmount = laserBeam.multishotAmount + 1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    Text("multishot: \(laserBeam.multishotAmount) -> \(laserBeam.multishotAmount + 1)")
                                }
                                VStack{
                                    Button("width"){
                                        laserBeam.width = laserBeam.width + 5
                                    }
                                    .buttonStyle(.borderedProminent)
                                    .disabled(laserBeam.width >= 200)
                                    if !(laserBeam.width >= 200){
                                        Text("range: \(laserBeam.width.formatted(.number)) -> \((laserBeam.width + 5).formatted(.number))")
                                    } else {
                                        Text("maxed (200)")
                                    }
                                }
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .center)
                    }
                }
                Tab("Upgrades", systemImage: "") {
                    List{
                        VStack{
                            Text("Note: every multiplier will truncate down")
                            Button("Damage multiplier"){
                                finalDmgMulti = finalDmgMulti + 0.1
                            }
                            .buttonStyle(.borderedProminent)
                            Text("\(finalDmgMulti.formatted(.number))x -> \((finalDmgMulti + 0.1).formatted(.number))x")
                            
                            Button("Eco multiplier"){
                                ecoMulti = ecoMulti + 0.1
                            }
                            .buttonStyle(.borderedProminent)
                            Text("\(ecoMulti.formatted(.number))x -> \((ecoMulti + 0.1).formatted(.number))x")
                            
                            Button("More time"){
                                timeMulti = timeMulti + 0.1
                            }
                            .buttonStyle(.borderedProminent)
                            Text("\(timeMulti.formatted(.number))x -> \((timeMulti + 0.1).formatted(.number))x")
                        }
                        .frame(maxWidth: .infinity, alignment: .center)
                    }
                }
                Tab("Settings", systemImage: "") {
                    List{
                        VStack{
                            Text("Enemy size (hitboxes will still count with 1x sizes)")
                            Slider(value: $enemySizeMulti, in: 0.5...2, step: 0.25) {
                            } minimumValueLabel: {
                                Text("0.5x")
                            } maximumValueLabel: {
                                Text("2x")
                            }
                        }
                    }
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
                    let minigunCoord = minigun.minigun(enemyArray: &manager.enemiesArray, deltaTime: updateInterval)
                    for coords in minigunCoord{
                        if coords[0] != -1.0 && coords[1] != -1.0{
                            minigunEffects.append(coords)
                        }
                    }
                
                    let bombCoord = bomb.bomb(enemyArray: &manager.enemiesArray, deltaTime: updateInterval)
                    for coords in bombCoord{
                        if coords[0] != -1.0 && coords[1] != -1.0{
                            bombEffects.append(coords)
                        }
                    }
                
                    let laserBeamCoord = laserBeam.LaserBeam(enemyArray: &manager.enemiesArray, deltaTime: updateInterval)
                    for coords in laserBeamCoord{
                        if coords[0] != -1.0 && coords[1] != -1.0{
                            laserBeamEffects.append(coords)
                        }
                    }
                
                    //weapon effect countdowns
                    for i in 0..<bombEffects.count{
                        bombEffects[i][2] = max(bombEffects[i][2] - updateInterval, 0)
                    }
                
                    for i in 0..<minigunEffects.count{
                        minigunEffects[i][2] = max(minigunEffects[i][2] - updateInterval, 0)
                    }
                
                    for i in 0..<laserBeamEffects.count{
                        laserBeamEffects[i][2] = max(laserBeamEffects[i][2] - updateInterval, 0)
                    }
                
                    await processGameTick()
                }
                try? await Task.sleep(for: .seconds(updateInterval))
            }
        }
    }
}

#Preview {
    ContentView()
}
