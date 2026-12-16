//
//  PlayerData.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/14/26.
//

import Foundation
import SwiftData
import Observation

@Observable
class playerData{
    
    let highRoundKey = "highestRound"

    var wallet: Int = 0
    
    var highestRound: Int {
        didSet {
            UserDefaults.standard.set(highestRound, forKey: highRoundKey)
        }
    }
    
    init(highestRound: Int) {
        self.highestRound = UserDefaults.standard.integer(forKey: highRoundKey)
    }
    
    func updateHighScore(_ round: Int){
        if round > highestRound {
            highestRound = round
        }
    }
    
    
    
}

