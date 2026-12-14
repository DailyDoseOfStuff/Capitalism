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
    var multishotAmount = 1
    

    init(fireRate: Double, damage: Int, cooldown: Double) {
        self.fireRate = fireRate
        self.damage = damage
        self.cooldown = cooldown
    }

    func minigun(enemyArray: inout [enemy], deltaTime: Double) -> [Double] {
        guard deltaTime > 0 else { return [-1,-1] }

        if cooldown > 0 {
            cooldown = max(0, cooldown - deltaTime)
            return [-1,-1]
        }

        let aliveIndices = enemyArray.indices.filter { !enemyArray[$0].dead }
        guard !aliveIndices.isEmpty else { return [-1,-1] }

        let targetIndex: Int
        if targetStrong {
            targetIndex = aliveIndices.max {
                enemyArray[$0].hp < enemyArray[$1].hp
            } ?? aliveIndices[0]
        } else {
            targetIndex = aliveIndices[Int.random(in: 0..<aliveIndices.count)]
        }

        enemyArray[targetIndex].hp = max(0, enemyArray[targetIndex].hp - damage)
        enemyArray[targetIndex].dead = enemyArray[targetIndex].hp == 0
        cooldown = fireRate
        return [enemyArray[targetIndex].position.x, enemyArray[targetIndex].position.y, 0.2]
    }
}
