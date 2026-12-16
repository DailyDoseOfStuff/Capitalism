//
//  Minigun.swift
//  Capitalism
//
//  Created by ALVIN WEI on 12/10/26.
//

import Foundation
class Minigun {
    var fireRate: Double
    var damage: Int
    var cooldown: Double
    var targetStrong = true
    var targetWeak = false
    var multishotAmount = 3
    var finalDmgMulti: Double
    var lifetimeDamage = 0
    

    init(fireRate: Double, damage: Int, cooldown: Double, finalDmgMulti: Double) {
        self.fireRate = fireRate
        self.damage = damage
        self.cooldown = cooldown
        self.finalDmgMulti = finalDmgMulti
    }

    func minigun(enemyArray: inout [enemy], deltaTime: Double) -> [[Double]] {
        guard deltaTime > 0 else { return [[-1,-1,0]] }

        var totalDamage = 0
        
        if cooldown > 0 {
            cooldown = max(0, cooldown - deltaTime)
            return [[-1,-1,0]]
        }

        let aliveIndices = enemyArray.indices.filter { !enemyArray[$0].dead }
        guard !aliveIndices.isEmpty else { return [[-1,-1,0]] }
        
        var returnArray: [[Double]] = []
        for _ in 0..<multishotAmount{
            let targetIndex: Int
            if targetStrong {
                targetIndex = aliveIndices.max {
                    enemyArray[$0].hp < enemyArray[$1].hp
                } ?? aliveIndices[0]
            } else if targetWeak {
                targetIndex = aliveIndices.min {
                    enemyArray[$0].hp < enemyArray[$1].hp
                } ?? aliveIndices[0]
            } else {
                targetIndex = aliveIndices[Int.random(in: 0..<aliveIndices.count)]
            }
            enemyArray[targetIndex].hp = max(0, enemyArray[targetIndex].hp - Int((Double(damage) * finalDmgMulti)))
            enemyArray[targetIndex].dead = enemyArray[targetIndex].hp == 0
            totalDamage = totalDamage + Int(Double(damage) * finalDmgMulti)
            //the 0.2 means that the bullet effect stays on screen for 0.1 seconds
            returnArray.append([enemyArray[targetIndex].position.x, enemyArray[targetIndex].position.y, 0.2])
        }
        print("Mini: \(totalDamage)")
        cooldown = fireRate
        lifetimeDamage = lifetimeDamage + totalDamage
        return returnArray
    }
}
