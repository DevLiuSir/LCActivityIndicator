//
//  LCSquareOrbitScatterView.swift
//  LCActivityIndicatorDemo
//
//  Created by DevLiuSir on 2023/12/17.
//

import SwiftUI

// MARK: - 中心方块与外围小方块聚散
struct SquareOrbitScatterView: View {
    var color: Color = .accentColor
    var centerSize: CGFloat = 16
    var outerSize: CGFloat = 6
    var orbitRadius: CGFloat = 13
    var duration: Double = 1.6

    var body: some View {
        TimelineView(.animation) { context in
            let t = context.date.timeIntervalSinceReferenceDate
            let progress = (t.truncatingRemainder(dividingBy: duration)) / duration
            let pulse = 0.5 + 0.5 * sin(progress * .pi * 2)
            let rotation = progress * 180

            ZStack {
                // 中心主方块
                RoundedRectangle(cornerRadius: 3.5, style: .continuous)
                    .fill(color)
                    .frame(width: centerSize, height: centerSize)
                    .scaleEffect(0.88 + 0.12 * (1 - pulse))

                // 外围 4 个小方块沿对角方向聚散
                ForEach(0..<4, id: \.self) { idx in
                    let baseAngle = Double(idx) * (.pi / 2) + .pi / 4
                    let dist = orbitRadius * (0.45 + 0.55 * pulse)
                    RoundedRectangle(cornerRadius: 2, style: .continuous)
                        .fill(color.opacity(0.45 + 0.55 * pulse))
                        .frame(width: outerSize, height: outerSize)
                        .offset(
                            x: cos(baseAngle) * dist,
                            y: sin(baseAngle) * dist
                        )
                }
            }
            .rotationEffect(.degrees(rotation))
            .frame(width: (orbitRadius + 8) * 2, height: (orbitRadius + 8) * 2)
        }
    }
}
