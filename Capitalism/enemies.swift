//
//  enemies.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/9/26.
//

import Foundation
import SwiftUI

struct enemy: Identifiable {
    let id = UUID()
    var dead: Bool = false
    var hp: Int
    var maxHp: Int
    var level: Int = 1
    var position: CGPoint
    var radius: CGFloat
    var wave: Int
    
    //for money calc
    var dmgTaken: Int = 0

    var color: Color {
        switch level {
        case 1:
            return .white
        case 2:
            return .green
        case 3:
            return .orange
        case 4:
            return .red
        default:
            return .white
        }
    }

    init(
        level: Int,
        position: CGPoint = .zero,
        radius: CGFloat = 20,
        wave: Int = 1
    ) {
        self.level = level
        self.position = position
        self.radius = radius

        switch level {
        case 1:
            self.maxHp = 10 + 2 * (wave - 1) * 5
        case 2:
            self.maxHp = 25 + 2 * (wave - 1) * 5
        case 3:
            self.maxHp = 50 + 2 * (wave - 1) * 5
        case 4:
            self.maxHp = 100 + 2 * (wave - 1) * 5
        default:
            self.maxHp = 10 + 2 * (wave - 1) * 5
        }

        self.hp = self.maxHp
        self.wave = wave
    }

    //takes dmgTaken off hp and returns the damage actually dealt (overkill doesn't count)
    mutating func applyDamage() -> Int {
        let dealt = min(hp, dmgTaken)
        hp -= dealt
        dmgTaken = 0
        dead = hp <= 0
        return dealt
    }

}
