//
//  ContentView.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/9/26.
//

import SwiftUI

struct ContentView: View {

    @State var enemies: [enemy] = []

    @State var currentEnemeies: [enemy] = []

    @State var start: Bool = false

    let fieldSize = CGSize(width: 370, height: 400)
    //spawning mechanic
    func spawnEnemy(level: Int, radius: CGFloat = 20) {
        let minX = radius
        let minY = radius + 16
        let maxX = fieldSize.width - minX
        let maxY = fieldSize.height - minY

        guard maxX > minX, maxY > minY else { return }

        let randomPosition = CGPoint(
            x: CGFloat.random(in: minX...maxX),
            y: CGFloat.random(in: minY...maxY)
        )

        enemies.append(
            enemy(level: level, position: randomPosition, radius: radius)
        )

    }

    var body: some View {
        VStack(alignment: .center) {
            ZStack {

                ForEach(enemies.filter { !$0.dead }) { bob in
                    EnemyView(bob: bob)
                        .position(bob.position)

                }
            }
            .frame(width: fieldSize.width, height: fieldSize.height)
            .border(.black, width: 2)
            .clipped()
            .onAppear {
                guard !start else { return }
                start = true
                for _ in 0..<5 {
                    let randLevel = Int.random(in: 1...4)
                    spawnEnemy(level: randLevel)
                }
            }
            
          //  Button("Spawn Random Enemy") {
            //                spawnEnemy(level: Int.random(in: 1...4))
              //              print(enemies)
                //        }
                  //      .buttonStyle(.borderedProminent)
            
        }
        .padding()

    }

}

#Preview {
    ContentView()
}
