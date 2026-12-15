//
//  EnemyView.swift
//  Capitalism
//
//  Created by ALLEN LIU on 12/9/26.
//

import SwiftUI

//Format the cirlces with the circle and their level
struct EnemyView: View {
    let bob: enemy
    let radius: CGFloat = 20

    //changes color depending on %hp left
    var hpColor: Color {
        let ratio = Double(bob.hp) / Double(bob.maxHp)

        switch ratio {
        case 0..<0.25:
            return .red
        case 0.25..<0.5:
            return .orange
        case 0.5..<0.75:
            return .yellow
        default:
            return .green
        }
    }

    var body: some View {
        VStack(spacing: 4) {
            Text("Hp: \(bob.hp) / \(bob.maxHp)")
                .font(.caption2)
            ProgressView(
                value: Double(max(0, bob.maxHp)),
                total: Double(bob.maxHp)
            )
            .progressViewStyle(.linear)
            .tint(hpColor)
            .frame(width: bob.radius * 1.5)
            Circle()
                .fill(bob.color)
                .stroke(.black, lineWidth: 2)
                .frame(width: radius * 2, height: radius * 2)
            Text("level: \(bob.level)")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }

    }
}

#Preview {
    HStack(spacing: 16) {
        EnemyView(bob: enemy(level: 1))
        EnemyView(bob: enemy(level: 2))
        EnemyView(bob: enemy(level: 3))
        EnemyView(bob: enemy(level: 4))
    }
    .padding()
}
