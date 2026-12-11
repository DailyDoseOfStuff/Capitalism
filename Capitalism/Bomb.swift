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

    init(radius: Double, damage: Int, firerate: Double) {
        self.radius = radius
        self.damage = damage
        self.firerate = firerate
    }
    
    func bomb(enemyArray: inout [enemy], deltaTime: Double){
        guard deltaTime > 0 else { return }
        
        if firerate > 0 {
            firerate = max(0, firerate - deltaTime)
            return
        }
        
        let aliveIndices = enemyArray.indices.filter { !enemyArray[$0].dead }
        guard !aliveIndices.isEmpty else { return }
        
        let xPosition = Int.random(in: 0...400)
        let yPosition = Int.random(in: 0...400)
        
        //needs fix; for each in loops assign as let instead of var
//        for enemy in enemyArray{
//            let xEnemy = Double(enemy.position.x)
//            let yEnemy = Double(enemy.position.y)
//            let calculation = pow((xEnemy - Double(xPosition)), 2) + pow((yEnemy - Double(yPosition)), 2)
//            if calculation <= pow(radius, 2){
//                enemy.hp = enemy.hp - damage
//            }
//        }
    }
}
