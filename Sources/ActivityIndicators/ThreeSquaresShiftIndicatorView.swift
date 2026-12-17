//
//  LCThreeSquaresShiftIndicatorView.swift
//  LCActivityIndicatorDemo
//
//  Created by DevLiuSir on 2023/12/17.
//
import SwiftUI

/// 三方块分步错位滑移指示器
public struct ThreeSquaresShiftIndicatorView: View {
    public var colors: [Color]
    public var blockSize: CGFloat
    public var spacing: CGFloat
    public var cornerRadius: CGFloat
    public var stepDuration: Double
    public var stepInterval: Double
    public var cyclePause: Double
    
    public init(
        colors: [Color] = [
            Color(red: 0.56, green: 0.84, blue: 0.12), // 上方方块
            Color(red: 0.18, green: 0.56, blue: 0.76), // 左下方块
            Color(red: 0.92, green: 0.34, blue: 0.18)  // 右下方块
        ],
        blockSize: CGFloat = 10,
        spacing: CGFloat = 2,
        cornerRadius: CGFloat = 2,
        stepDuration: Double = 0.5,
        stepInterval: Double = 0.3,
        cyclePause: Double = 0.2
    ) {
        self.colors = colors
        self.blockSize = blockSize
        self.spacing = spacing
        self.cornerRadius = cornerRadius
        self.stepDuration = max(stepDuration, 0.05)
        self.stepInterval = max(stepInterval, 0.05)
        self.cyclePause = max(cyclePause, 0)
    }
    
    private var unitStep: CGFloat {
        blockSize + spacing
    }
    
    private var steps: [(index: Int, offset: CGSize)] {
        let u = unitStep
        let groups: [[CGSize]] = [
            [
                CGSize(width: u, height: 0),
                CGSize(width: 0, height: -u),
                CGSize(width: -u, height: 0)
            ],
            [
                CGSize(width: u, height: u),
                CGSize(width: u, height: -u),
                CGSize(width: -u, height: -u)
            ],
            [
                CGSize(width: 0, height: u),
                CGSize(width: u, height: 0),
                CGSize(width: 0, height: -u)
            ],
            [
                .zero,
                .zero,
                .zero
            ]
        ]
        
        return groups.enumerated().flatMap { _, group in
            group.enumerated().map { idx, size in
                (index: idx, offset: size)
            }
        }
    }
    
    public var body: some View {
        TimelineView(.animation) { context in
            let elapsed = context.date.timeIntervalSinceReferenceDate
            let allSteps = steps
            let activeDuration = Double(allSteps.count) * stepInterval + stepDuration
            let totalDuration = max(activeDuration + cyclePause, 0.1)
            let localTime = elapsed.truncatingRemainder(dividingBy: totalDuration)
            
            let currentOffsets = offsets(at: localTime, steps: allSteps)
            let c0 = colors.indices.contains(0) ? colors[0] : .green
            let c1 = colors.indices.contains(1) ? colors[1] : .blue
            let c2 = colors.indices.contains(2) ? colors[2] : .orange
            let rowWidth = blockSize * 2 + spacing
            
            VStack(spacing: spacing) {
                HStack(spacing: spacing) {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(c0)
                        .frame(width: blockSize, height: blockSize)
                        .offset(currentOffsets[0])
                }
                .frame(width: rowWidth, alignment: .leading)
                
                HStack(spacing: spacing) {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(c1)
                        .frame(width: blockSize, height: blockSize)
                        .offset(currentOffsets[1])
                    
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(c2)
                        .frame(width: blockSize, height: blockSize)
                        .offset(currentOffsets[2])
                }
            }
        }
    }
    
    private func offsets(at localTime: Double, steps: [(index: Int, offset: CGSize)]) -> [CGSize] {
        var result = Array(repeating: CGSize.zero, count: 3)
        
        // 先算出每个方块在最新一次已完成/进行中步骤前的起点
        var blockStart = Array(repeating: CGSize.zero, count: 3)
        var blockEnd = Array(repeating: CGSize.zero, count: 3)
        var blockT = Array(repeating: 1.0, count: 3)
        
        for (stepIndex, step) in steps.enumerated() {
            let startTime = Double(stepIndex) * stepInterval
            if localTime < startTime { break }
            
            let rawT = (localTime - startTime) / stepDuration
            let clampedT = min(max(rawT, 0), 1)
            
            // 该方块上一步结束时的位置作为本次起点
            let previousPos = interpolate(from: blockStart[step.index], to: blockEnd[step.index], t: easeInOut(blockT[step.index]))
            blockStart[step.index] = previousPos
            blockEnd[step.index] = step.offset
            blockT[step.index] = clampedT
        }
        
        for i in 0..<3 {
            result[i] = interpolate(from: blockStart[i], to: blockEnd[i], t: easeInOut(blockT[i]))
        }
        
        return result
    }
    
    private func interpolate(from: CGSize, to: CGSize, t: Double) -> CGSize {
        CGSize(
            width: from.width + (to.width - from.width) * t,
            height: from.height + (to.height - from.height) * t
        )
    }
    
    private func easeInOut(_ t: Double) -> Double {
        t < 0.5 ? 2 * t * t : 1 - pow(-2 * t + 2, 2) / 2
    }
}
