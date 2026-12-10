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
    
    func minigun(enemyArray: [enemy]) {
        var index = Int.random(in: 0...enemyArray.count)
        var indexHighestHp = 0
        var highestHp = enemyArray[0].hp
        for var i in 1...enemyArray.count{
            if enemyArray[i].hp > highestHP {
                indexHighestHp = i
            }
        }
        
        if targetStrong {
            enemyArray[indexHighestHp].hp -= 1
        } else {
            enemyArray[index].hp -= 1
        }
        
    }
    
}
