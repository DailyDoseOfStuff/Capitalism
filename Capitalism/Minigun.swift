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

    init(fireRate: Double, damage: Int, cooldown: Double) {
        self.fireRate = fireRate
        self.damage = damage
        self.cooldown = cooldown
    }

    func minigun(enemyArray: inout [enemy], deltaTime: Double) {
        guard deltaTime > 0 else { return }

        if cooldown > 0 {
            cooldown = max(0, cooldown - deltaTime)
            return
        }

        let aliveIndices = enemyArray.indices.filter { !enemyArray[$0].dead }
        guard !aliveIndices.isEmpty else { return }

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
    }
}
