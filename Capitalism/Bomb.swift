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
}
