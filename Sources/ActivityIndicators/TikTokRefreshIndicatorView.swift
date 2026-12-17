//
//  LCTikTokRefreshIndicatorView.swift
//  LCActivityIndicatorDemo
//
//  Created by DevLiuSir on 2023/12/17.
//
import SwiftUI

/// TikTok 风格双色重叠刷新加载指示器
struct TikTokRefreshIndicatorView: View {
    let primaryColor: Color
    let secondaryColor: Color
    let circleDiameter: CGFloat
    let animationDuration: Double
    
    init(
        primaryColor: Color = .cyan,
        secondaryColor: Color = .red,
        circleDiameter: CGFloat = 20,
        animationDuration: Double = 0.8
    ) {
        self.primaryColor = primaryColor
        self.secondaryColor = secondaryColor
        self.circleDiameter = circleDiameter
        self.animationDuration = animationDuration
    }
    
    var body: some View {
        TimelineView(.animation) { timeline in
            Canvas { graphicsContext, canvasSize in
                renderAnimatedCircles(
                    graphicsContext: graphicsContext,
                    canvasSize: canvasSize,
                    currentTime: timeline.date
                )
            }
        }
    }
    
    private func renderAnimatedCircles(
        graphicsContext: GraphicsContext,
        canvasSize: CGSize,
        currentTime: Date
    ) {
        let safeDuration = max(animationDuration, 0.05)
        let timeInterval = currentTime.timeIntervalSinceReferenceDate
        let phase = timeInterval.truncatingRemainder(dividingBy: safeDuration) / safeDuration
        
        let centerX = canvasSize.width / 2
        let centerY = canvasSize.height / 2
        
        let circle1Center = CGPoint(x: centerX + cos(phase * .pi * 2) * circleDiameter, y: centerY)
        let circle2Center = CGPoint(x: centerX - cos(phase * .pi * 2) * circleDiameter, y: centerY)
        
        var blendContext = graphicsContext
        blendContext.blendMode = .darken
        
        drawCircle(
            in: blendContext,
            center: circle1Center,
            color: primaryColor,
            scale: 1 + sin(phase * .pi * 2) * 0.2
        )
        drawCircle(
            in: blendContext,
            center: circle2Center,
            color: secondaryColor,
            scale: 1 - sin(phase * .pi * 2) * 0.2
        )
    }
    
    private func drawCircle(
        in context: GraphicsContext,
        center: CGPoint,
        color: Color,
        scale: CGFloat
    ) {
        var localContext = context
        localContext.translateBy(x: center.x, y: center.y)
        localContext.scaleBy(x: scale, y: scale)
        
        let circleRect = CGRect(
            x: -circleDiameter / 2,
            y: -circleDiameter / 2,
            width: circleDiameter,
            height: circleDiameter
        )
        let circlePath = Path(ellipseIn: circleRect)
        localContext.fill(circlePath, with: .color(color))
    }
}
