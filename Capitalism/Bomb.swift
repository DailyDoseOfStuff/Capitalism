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

    init(radius: Double, damage: Int, firerate: Double, cooldown: Double, explosionDuration: Double) {
        self.radius = radius
        self.damage = damage
        self.firerate = firerate
        self.cooldown = cooldown
        self.explosionDuration = explosionDuration
    }

    func bomb(enemyArray: inout [enemy], deltaTime: Double) -> [Double] {
        guard deltaTime > 0 else { return [-1,-1] }

        if cooldown > 0 {
            cooldown = max(0, cooldown - deltaTime)
            return [-1,-1]
        }

        let aliveIndices = enemyArray.indices.filter { !enemyArray[$0].dead }
        guard !aliveIndices.isEmpty else { return [-1,-1] }

        let xPosition = Int.random(in: Int(0 + radius)...Int(400 - radius))
        let yPosition = Int.random(in: Int(0 + radius)...Int(400 - radius))
                
        var totalDamage = 0
        for i in 0..<aliveIndices.count{
            let xEnemy = Double(enemyArray[i].position.x)
            let yEnemy = Double(enemyArray[i].position.y)
            let calculation = pow((xEnemy - Double(xPosition)), 2) + pow((yEnemy - Double(yPosition)), 2)
            //i added 20 so that it counts even if it just touches the enemy (enemy radius size is 20)
            if calculation <= pow(radius + 20, 2){
                enemyArray[i].hp = enemyArray[i].hp - damage
                totalDamage += damage
            }
        }
        print("bombed: \(totalDamage)")
        cooldown = firerate
        return [Double(xPosition), Double(yPosition), explosionDuration]
    }
}
