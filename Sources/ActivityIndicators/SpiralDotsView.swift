//
//  LCSpiralDotsView.swift
//  LCActivityIndicatorDemo
//
//  Created by DevLiuSir on 2023/12/17.
//

import SwiftUI

// MARK: - 螺旋点阵旋转
struct SpiralDotsView: View {
    var color: Color = .accentColor
    var radius: CGFloat = 14
    var dotCount: Int = 18
    var duration: Double = 1.6

    var body: some View {
        TimelineView(.animation) { context in
            let t = context.date.timeIntervalSinceReferenceDate
            let progress = (t.truncatingRemainder(dividingBy: duration)) / duration
            let spin = progress * .pi * 2

            ZStack {
                ForEach(0..<dotCount, id: \.self) { i in
                    let ratio = Double(i) / Double(max(1, dotCount - 1))
                    let r = radius * (0.2 + 0.8 * ratio)
                    let theta = spin + ratio * .pi * 3.5
                    let size = 2.2 + 2.4 * ratio

                    Circle()
                        .fill(color.opacity(0.3 + 0.7 * ratio))
                        .frame(width: size, height: size)
                        .offset(x: cos(theta) * r, y: sin(theta) * r)
                }
            }
            .frame(width: radius * 2.4, height: radius * 2.4)
        }
    }
}
