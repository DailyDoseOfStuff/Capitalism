//
//  LaserBeam.swift
//  Capitalism
//
//  Created by Alvin Wei on 12/15/26.
//

import Foundation
class LaserBeam{
    var width: Double
    var damage: Int
    var firerate: Double
    var cooldown: Double
    var multishotAmount = 3
    var finalDmgMulti: Double
    var targetRandomAngle = true
    var targetHorizontal = false
    var lifetimeDamage = 0
    
    init(width: Double, damage: Int, firerate: Double, cooldown: Double, finalDmgMulti: Double) {
        self.width = width
        self.damage = damage
        self.firerate = firerate
        self.cooldown = cooldown
        self.finalDmgMulti = finalDmgMulti
    }
    
    func LaserBeam(enemyArray: inout [enemy], deltaTime: Double) -> [[Double]] {
        guard deltaTime > 0 else { return [[-1,-1,-1,-1]] }
        
        if cooldown > 0 {
            cooldown = max(0, cooldown - deltaTime)
            return [[-1,-1,-1,-1]]
        }
        
        let aliveIndices = enemyArray.indices.filter { !enemyArray[$0].dead }
        guard !aliveIndices.isEmpty else { return [[-1,-1,-1,-1]] }
        
        var totalDamage = 0
        var returnArray: [[Double]] = []
        for i in 0..<multishotAmount{
            if targetRandomAngle{
                var xPosition1 = 0
                var xPosition2 = 0
                var yPosition1 = 0
                var yPosition2 = 0
                
                while xPosition1 == xPosition2 && yPosition1 == yPosition2 {
                    xPosition1 = Int.random(in: Int(0)...Int(400))
                    yPosition1 = Int.random(in: Int(0)...Int(400))
                    xPosition2 = Int.random(in: Int(0)...Int(400))
                    yPosition2 = Int.random(in: Int(0)...Int(400))
                }
                
                let slope = Double(yPosition1 - yPosition2)/Double(xPosition1 - xPosition2)
                let interceptPoint = (Double(xPosition1) * slope * -1.0) + Double(yPosition1)
                let interceptChange = sqrt(pow(((width/2) + 20.0), 2) + pow(((width/2) + 20.0) * slope, 2))
                let laserRotation = atan(slope)
                
                for i in 0..<aliveIndices.count{
                    let xEnemy = Double(enemyArray[i].position.x)
                    let yEnemy = Double(enemyArray[i].position.y)
                    
                    //print("x:\(xEnemy), y:\(yEnemy), xPosition1:\(xPosition1), xPosition2:\(xPosition2), yPosition1:\(yPosition1), yPosition2:\(yPosition2), slope:\(slope), intercept:\(interceptPoint), intercept change:\(interceptChange), rotation:\(laserRotation)")
                    
                    if ((slope * xEnemy) + interceptPoint + interceptChange) >= yEnemy &&  ((slope * xEnemy) + interceptPoint - interceptChange) <= yEnemy{
                        enemyArray[i].hp = enemyArray[i].hp - Int(Double(damage) * finalDmgMulti)
                        totalDamage += (damage * Int(finalDmgMulti))
                    }
                }
                returnArray.append([Double(xPosition1), Double(yPosition1), 0.5, Double(width), Double(laserRotation)])
            }
            else if targetHorizontal{
                
                let slope = 0.0
                let interceptPoint = Double(Int.random(in: Int(0)...Int(400)))
                let interceptChange = (width/2) + 20.0
                let laserRotation = 0.0
                
                for i in 0..<aliveIndices.count{
                    let xEnemy = Double(enemyArray[i].position.x)
                    let yEnemy = Double(enemyArray[i].position.y)

                    
                    if ((slope * xEnemy) + interceptPoint + interceptChange) >= yEnemy &&  ((slope * xEnemy) + interceptPoint - interceptChange) <= yEnemy{
                        enemyArray[i].hp = enemyArray[i].hp - Int(Double(damage) * finalDmgMulti)
                        totalDamage += (damage * Int(finalDmgMulti))
                    }
                }
                returnArray.append([0.0, Double(interceptPoint), 0.5, Double(width), Double(laserRotation)])
            } else {
                //let slope = 0.0
                let xInterceptPoint = Double(Int.random(in: Int(0)...Int(400)))
                let interceptChange = (width/2) + 20.0
                let laserRotation = 3.1415/2
                
                for i in 0..<aliveIndices.count{
                    let xEnemy = Double(enemyArray[i].position.x)
                    let yEnemy = Double(enemyArray[i].position.y)

                    
                    if xEnemy <= xInterceptPoint + interceptChange && xEnemy >= xInterceptPoint - interceptChange{
                        enemyArray[i].hp = enemyArray[i].hp - Int(Double(damage) * finalDmgMulti)
                        totalDamage += (damage * Int(finalDmgMulti))
                    }
                }
                returnArray.append([xInterceptPoint, 0.0, 0.5, Double(width), Double(laserRotation)])
            }
        }
        //print("bomb: \(totalDamage)")
        cooldown = firerate
        lifetimeDamage = lifetimeDamage + totalDamage
        print("laser beam: \(totalDamage)")
        return returnArray
    }
}
