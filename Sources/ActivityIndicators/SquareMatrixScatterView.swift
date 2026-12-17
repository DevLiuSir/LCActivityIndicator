//
//  LCIndicator34SquareMatrixScatterView.swift
//  LCActivityIndicatorDemo
//
//  Created by DevLiuSir on 2023/12/17.
//

import SwiftUI

// MARK: - 中心方块与外围小方块聚散矩阵
struct SquareMatrixScatterView: View {
    var color: Color = .accentColor
    var centerSize: CGFloat = 14
    var outerSize: CGFloat = 5
    var scatterDistance: CGFloat = 12
    var duration: Double = 1.5
    
    // 外围 8 个方向的小方块角点与边中点
    private let directions: [(dx: CGFloat, dy: CGFloat)] = [
        (-1, -1), (0, -1), (1, -1),
        (-1,  0),          (1,  0),
        (-1,  1), (0,  1), (1,  1)
    ]
    
    var body: some View {
        TimelineView(.animation) { context in
            let t = context.date.timeIntervalSinceReferenceDate
            let progress = (t.truncatingRemainder(dividingBy: duration)) / duration
            let expand = 0.5 + 0.5 * sin(progress * .pi * 2)
            
            ZStack {
                // 中心方块
                RoundedRectangle(cornerRadius: 2.5, style: .continuous)
                    .fill(color)
                    .frame(width: centerSize, height: centerSize)
                    .scaleEffect(0.85 + 0.15 * (1 - expand))
                
                // 外围小方块聚散
                ForEach(Array(directions.enumerated()), id: \.offset) { idx, dir in
                    let localWave = 0.5 + 0.5 * cos((progress - Double(idx) * 0.08) * .pi * 2)
                    let dist = scatterDistance * (0.45 + 0.55 * expand)
                    
                    RoundedRectangle(cornerRadius: 1.5, style: .continuous)
                        .fill(color.opacity(0.35 + 0.65 * localWave))
                        .frame(width: outerSize, height: outerSize)
                        .scaleEffect(0.7 + 0.3 * localWave)
                        .offset(
                            x: dir.dx * dist,
                            y: dir.dy * dist
                        )
                }
            }
            .frame(width: scatterDistance * 2.4, height: scatterDistance * 2.4)
        }
    }
}
