//
//  Waves.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/13/26.
//

import Foundation
import SwiftUI

//checks to see if eneimies are all dead or if timer is 0.
//Win con: Defeat all eneimes
//Lose con: Timer goes to 0 and there is at least 1 enemy alive

@Observable
class waveManager {

    var enemiesArray: [enemy]
    var currentWave: Int = 1
    var isRunning: Bool = false
    var isGameOver: Bool = false
    
    var timer: Timer?
    var timeRemaining: Int = 300
    var waveTime: Int = 300
    var player: playerData = playerData(highestRound: 0)

    init(enemiesArray: [enemy] = []) {
        self.enemiesArray = enemiesArray
    }
    
    

    //startGame
    func start() {
        guard !isRunning, !isGameOver ,timeRemaining > 0 else { return }

        isRunning = true

        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) {
            [weak self] _ in
            Task { @MainActor in
                self?.tick()
            }

        }
    }
    
    //stopGame
    func stop(){
        isRunning = false
        timer?.invalidate()
        timer = nil
    }
    
    //check lose con every timer tick
    func tick() {
        let enemiesAlive = enemiesArray.contains{ !$0.dead }
        
        if !enemiesAlive {
            advanceWave()
            return
        }
        
        if timeRemaining > 0 {
            timeRemaining -= 1
        }
        
        if timeRemaining == 0 && enemiesAlive {
            player.updateHighScore(currentWave)
            stop()
            isGameOver = true
        }
        
    }

    
    //nextwave
    func advanceWave() {
        currentWave += 1
        timeRemaining = waveTime
    }
    
    //reset game
    func reset() {
        stop()
        currentWave = 1
        timeRemaining = waveTime
        isGameOver = false
        enemiesArray.removeAll()
        player.wallet = 0
    }
}
