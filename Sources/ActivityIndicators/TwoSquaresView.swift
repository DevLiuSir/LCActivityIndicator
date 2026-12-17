//
//  LCIndicator30TwoSquaresView.swift
//  LCActivityIndicatorDemo
//
//  Created by DevLiuSir on 2023/12/17.
//
import SwiftUI

/// 双方块对角错位旋转循环
struct TwoSquaresView: View {
    var color: Color = .accentColor
    var blockSize: CGFloat = 10
    var offsetDistance: CGFloat = 7
    var cornerRadius: CGFloat = 2
    var duration: Double = 1.2

    var body: some View {
        TimelineView(.animation) { context in
            let t = context.date.timeIntervalSinceReferenceDate
            let progress = (t.truncatingRemainder(dividingBy: duration)) / duration
            let angle = progress * .pi * 2
            let pulse = 0.5 + 0.5 * sin(progress * .pi * 2)

            ZStack {
                // 对角方块 A
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(color)
                    .frame(width: blockSize, height: blockSize)
                    .scaleEffect(0.85 + 0.15 * pulse)
                    .offset(
                        x: cos(angle) * offsetDistance,
                        y: sin(angle) * offsetDistance
                    )

                // 对角方块 B（相位相差 π）
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(color.opacity(0.75))
                    .frame(width: blockSize, height: blockSize)
                    .scaleEffect(0.85 + 0.15 * (1 - pulse))
                    .offset(
                        x: cos(angle + .pi) * offsetDistance,
                        y: sin(angle + .pi) * offsetDistance
                    )
            }
            .frame(width: (blockSize + offsetDistance) * 2, height: (blockSize + offsetDistance) * 2)
        }
    }
}
