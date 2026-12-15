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
    @State private var bombEffects: [[Double]] = []
    @State private var minigunEffects: [[Double]] = []
    @State private var finalDmgMulti = 1.0
    @State private var ecoMulti = 1.0
    @State private var timeMulti = 1.0

    private let minigun = Minigun(fireRate: 0.5, damage: 1, cooldown: 0, finalDmgMulti: 1.0)
    private let bomb = Bomb(radius: 80, damage: 1, firerate: 3, cooldown: 0, explosionDuration: 0.5, finalDmgMulti: 1.0)
    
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
                        //shows the alive enemies
                        ForEach(enemies.filter { !$0.dead }) { target in
                            EnemyView(bob: target)
                                .position(target.position)
                        }
                        
                        //makes bomb effects
                        ForEach(bombEffects.filter{ !($0[2] == 0.0 || $0[2] == -1.0)}, id: \.self){ coordinate in
                            BombView(radius: bomb.radius)
                                .position(x: CGFloat(coordinate[0]), y: CGFloat(coordinate[1]))
                        }
                        
                        //makes minigun effects
                        ForEach(minigunEffects.filter{ !($0[2] == 0.0 || $0[2] == -1.0)}, id: \.self){ coordinate in
                            MinigunView()
                                .position(x: CGFloat(coordinate[0]), y: CGFloat(coordinate[1]))
                        }
                    }
                    .frame(width: fieldSize.width, height: fieldSize.height)
                    .border(.black, width: 2)
                    .clipped()
                    .onAppear {
                        guard !hasSpawnedEnemies else { return }
                        hasSpawnedEnemies = true
                        for _ in 0..<10 {
                            spawnEnemy(level: Int.random(in: 1...4))
                        }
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
                    }
                }
                Tab("Weapons", systemImage: "") {
                    List(){
                        VStack{
                            Text("minigun upgrades")
                            HStack(alignment: .center){
                                VStack{
                                    Button("upgrade dmg"){
                                        minigun.damage = minigun.damage + 1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    Text("dmg: \(minigun.damage) -> \(minigun.damage + 1)")
                                }
                                VStack{
                                    Button("upgrade firerate"){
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
                                    Button("upgrade multishot"){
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
                                    Button("Upgrade dmg"){
                                        bomb.damage = bomb.damage + 1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    Text("damage: \(bomb.damage) -> \(bomb.damage + 1)")
                                }
                                VStack{
                                    Button("upgrade firerate"){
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
                                    Button("upgrade multishot"){
                                        bomb.multishotAmount = bomb.multishotAmount + 1
                                    }
                                    .buttonStyle(.borderedProminent)
                                    Text("multishot: \(bomb.multishotAmount) -> \(bomb.multishotAmount + 1)")
                                }
                                VStack{
                                    Button("upgrade AOE range"){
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
                        }
                        .frame(maxWidth: .infinity, alignment: .center)
                    }
                }
                Tab("Upgrades", systemImage: "") {
                    List{
                        VStack{
                            Button("Damage multiplier"){
                                finalDmgMulti = finalDmgMulti + 0.1
                            }
                            .buttonStyle(.borderedProminent)
                            Text("x\(finalDmgMulti.formatted(.number)) -> x\((finalDmgMulti + 0.1).formatted(.number))")
                            
                            Button("Eco multiplier"){
                                ecoMulti = ecoMulti + 0.1
                            }
                            .buttonStyle(.borderedProminent)
                            Text("x\(ecoMulti.formatted(.number)) -> x\((ecoMulti + 0.1).formatted(.number))")
                            
                            Button("More time"){
                                timeMulti = timeMulti + 0.1
                            }
                            .buttonStyle(.borderedProminent)
                            Text("x\(timeMulti.formatted(.number)) -> x\((timeMulti + 0.1).formatted(.number))")
                        }
                        .frame(maxWidth: .infinity, alignment: .center)
                    }
                }
                Tab("Settings", systemImage: "") {
                    Text("set")
                }
            }
        }
        .task {
            while !Task.isCancelled {
                //weapon functions
                let minigunCoord = minigun.minigun(enemyArray: &enemies, deltaTime: updateInterval)
                for coords in minigunCoord{
                    if coords[0] != -1.0 && coords[1] != -1.0{
                        minigunEffects.append(coords)
                    }
                }
                
                let bombCoord = bomb.bomb(enemyArray: &enemies, deltaTime: updateInterval)
                for coords in bombCoord{
                    if coords[0] != -1.0 && coords[1] != -1.0{
                        bombEffects.append(coords)
                    }
                }
                
                //weapon effect countdowns
                for i in 0..<bombEffects.count{
                    bombEffects[i][2] = max(bombEffects[i][2] - updateInterval, 0)
                }
                
                for i in 0..<minigunEffects.count{
                    minigunEffects[i][2] = max(minigunEffects[i][2] - updateInterval, 0)
                }
                
                try? await Task.sleep(for: .seconds(updateInterval))
            }
        }
    }
}

#Preview {
    ContentView()
}
