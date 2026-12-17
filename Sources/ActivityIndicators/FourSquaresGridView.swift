//
//  LCFourSquaresGridView.swift
//  LCActivityIndicatorDemo
//
//  Created by DevLiuSir on 2023/12/17.
//

import SwiftUI

/// 四方块网格协同变化
struct FourSquaresGridView: View {
    var color: Color = .accentColor
    var squareSize: CGFloat = 11
    var spacing: CGFloat = 5
    var duration: Double = 1.4
    
    var body: some View {
        TimelineView(.animation) { context in
            let t = context.date.timeIntervalSinceReferenceDate
            let progress = (t.truncatingRemainder(dividingBy: duration)) / duration
            let angle = progress * 360
            
            let totalSize = squareSize * 2 + spacing
            VStack(spacing: spacing) {
                HStack(spacing: spacing) {
                    squareItem(index: 0, progress: progress)
                    squareItem(index: 1, progress: progress)
                }
                HStack(spacing: spacing) {
                    squareItem(index: 2, progress: progress)
                    squareItem(index: 3, progress: progress)
                }
            }
            .rotationEffect(.degrees(angle))
            .frame(width: totalSize + 6, height: totalSize + 6)
        }
    }
    
    private func squareItem(index: Int, progress: Double) -> some View {
        let wave = 0.5 + 0.5 * cos((progress - Double(index) * 0.25) * .pi * 2)
        return RoundedRectangle(cornerRadius: 2.5, style: .continuous)
            .fill(color.opacity(0.4 + 0.6 * wave))
            .frame(width: squareSize, height: squareSize)
            .scaleEffect(0.75 + 0.25 * wave)
    }
}
