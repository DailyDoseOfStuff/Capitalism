//
//  Bomb.swift
//  Capitalism
//
//  Created by ALVIN WEI on 12/10/26.
//

import Foundation
class Bomb{
    var radius: Double
    var damage: Int
    var firerate: Double
    var cooldown: Double
    var explosionDuration: Double
    var multishotAmount = 3
    var finalDmgMulti: Double
    var targetRandomPosition = true
    var targetStrong = false
    var lifetimeDamage = 0
    
    init(radius: Double, damage: Int, firerate: Double, cooldown: Double, explosionDuration: Double, finalDmgMulti: Double) {
        self.radius = radius
        self.damage = damage
        self.firerate = firerate
        self.cooldown = cooldown
        self.explosionDuration = explosionDuration
        self.finalDmgMulti = finalDmgMulti
    }
    
    func bomb(enemyArray: inout [enemy], deltaTime: Double) -> [[Double]] {
        guard deltaTime > 0 else { return [[-1,-1, 0]] }
        
        if cooldown > 0 {
            cooldown = max(0, cooldown - deltaTime)
            return [[-1,-1,0]]
        }
        
        let aliveIndices = enemyArray.indices.filter { !enemyArray[$0].dead }
        guard !aliveIndices.isEmpty else { return [[-1,-1, 0]] }
        
        var totalDamage = 0
        var returnArray: [[Double]] = []
        for i in 0..<multishotAmount{
            if targetRandomPosition{
                let xPosition = Int.random(in: Int(0)...Int(400))
                let yPosition = Int.random(in: Int(0)...Int(400))
                
                for i in 0..<aliveIndices.count{
                    let xEnemy = Double(enemyArray[i].position.x)
                    let yEnemy = Double(enemyArray[i].position.y)
                    let calculation = pow((xEnemy - Double(xPosition)), 2) + pow((yEnemy - Double(yPosition)), 2)
                    //i added 20 so that it counts even if it just touches the enemy (enemy radius size is 20)
                    if calculation <= pow(radius + 20, 2){
                        enemyArray[i].hp = enemyArray[i].hp - Int(Double(damage) * finalDmgMulti)
                        totalDamage += (damage * Int(finalDmgMulti))
                    }
                }
                returnArray.append([Double(xPosition), Double(yPosition), explosionDuration])
            } else if targetStrong{
                let targetIndex = aliveIndices.max {
                    enemyArray[$0].hp < enemyArray[$1].hp
                } ?? aliveIndices[0]
                let xPosition = enemyArray[targetIndex].position.x
                let yPosition = enemyArray[targetIndex].position.y
                
                for i in 0..<aliveIndices.count{
                    let xEnemy = Double(enemyArray[i].position.x)
                    let yEnemy = Double(enemyArray[i].position.y)
                    let calculation = pow((xEnemy - Double(xPosition)), 2) + pow((yEnemy - Double(yPosition)), 2)
                    //i added 20 so that it counts even if it just touches the enemy (enemy radius size is 20)
                    if calculation <= pow(radius + 20, 2){
                        enemyArray[i].hp = enemyArray[i].hp - Int(Double(damage) * finalDmgMulti)
                        totalDamage += (damage * Int(finalDmgMulti))
                    }
                }
                returnArray.append([Double(xPosition), Double(yPosition), explosionDuration])
            } else {
                let targetIndex = aliveIndices.min {
                    enemyArray[$0].hp < enemyArray[$1].hp
                } ?? aliveIndices[0]
                let xPosition = enemyArray[targetIndex].position.x
                let yPosition = enemyArray[targetIndex].position.y
                
                for i in 0..<aliveIndices.count{
                    let xEnemy = Double(enemyArray[i].position.x)
                    let yEnemy = Double(enemyArray[i].position.y)
                    let calculation = pow((xEnemy - Double(xPosition)), 2) + pow((yEnemy - Double(yPosition)), 2)
                    //i added 20 so that it counts even if it just touches the enemy (enemy radius size is 20)
                    if calculation <= pow(radius + 20, 2){
                        enemyArray[i].hp = enemyArray[i].hp - Int(Double(damage) * finalDmgMulti)
                        totalDamage += (damage * Int(finalDmgMulti))
                    }
                }
                returnArray.append([Double(xPosition), Double(yPosition), explosionDuration])
            }
        }
        print("bomb: \(totalDamage)")
        cooldown = firerate
        lifetimeDamage = lifetimeDamage + totalDamage
        return returnArray
    }
}
