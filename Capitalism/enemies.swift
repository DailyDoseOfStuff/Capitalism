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

    init(level: Int, position: CGPoint = .zero, radius: CGFloat = 20) {
        self.level = level
        self.position = position
        self.radius = radius

        switch level {
        case 1:
            self.maxHp = 10
        case 2:
            self.maxHp = 25
        case 3:
            self.maxHp = 50
        case 4:
            self.maxHp = 100
        default:
            self.maxHp = 10
        }

        self.hp = self.maxHp
    }

}
