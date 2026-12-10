//
//  ContentView.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/9/26.
//

import SwiftUI

struct ContentView: View {
    
    @State var enemies: [enemy] = [
        enemy(level: 1),
        enemy(level: 2),
        enemy(level: 3),
        enemy(level: 4)
    ]
    
    var body: some View {
        VStack {
            ForEach(enemies) { dot in
               
                if !dot.dead {
                    EnemyView(bob: dot)
                }
               
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
