//
//  LCClockHandSpinnerView.swift
//  LCActivityIndicatorDemo
//
//  Created by DevLiuSir on 2023/12/17.
//

import SwiftUI

// MARK: - 时钟指针旋转
struct ClockHandSpinnerView: View {
    var color: Color = .accentColor
    var size: CGFloat = 24
    var duration: Double = 1.0
    
    var body: some View {
        TimelineView(.animation) { context in
            let t = context.date.timeIntervalSinceReferenceDate
            let progress = (t.truncatingRemainder(dividingBy: duration)) / duration
            let angle = progress * 360
            
            ZStack {
                Circle()
                    .stroke(color.opacity(0.35), lineWidth: 2)
                    .frame(width: size, height: size)
                
                Capsule()
                    .fill(color)
                    .frame(width: 2.2, height: size * 0.42)
                    .offset(y: -size * 0.16)
                    .rotationEffect(.degrees(angle))
            }
            .frame(width: size + 4, height: size + 4)
        }
    }
}
