//
//  enemies.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/9/26.
//

import Foundation
import SwiftUI


struct enemies : Identifiable{
    let id = UUID()
    var dead:Bool = false
    var hp: Int
    var level: Int = 1
    
    init(level: Int) {
        self.level = level
        
        switch level {
        case 1:
            self.hp = 10
        case 2:
            self.hp = 25
        case 3:
            self.hp = 50
        case 4:
            self.hp = 100
        default:
            self.hp = 10
        }
        
    }
    
    
    
    
}
