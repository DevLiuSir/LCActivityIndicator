//
//  LCIndicatorType.swift
//  LCActivityIndicator
//
//  Created by DevLiuSir on 2020/3/26.
//


import SwiftUI

/// 动画类型枚举
public enum LCIndicatorType {
    
    /// 默认类型，传入点的数量
    case `default`(count: Int)
    
    /// 三个点旋转动画
    case threeBallsRotation(Color, size: CGFloat)
    
    /// 三个点形成三角形的旋转动画
    case threeBallsTriangle(Color, size: CGFloat)
    
    /// 三个点上下弹跳动画
    case threeBallsBouncing(Color, size: CGFloat, speed: CGFloat)
    
    /// 双螺旋动画
    case doubleHelix(Color, size: CGFloat, count: Int)
    
    /// 弧形指示器，创建多个弧线
    case arcs(count: Int, lineWidth: CGFloat)
    
    /// 旋转点指示器，多个点旋转
    case rotatingDots(count: Int)
    
    /// 闪烁点指示器，点在变化中不断闪烁
    case flickeringDots(count: Int)
    
    /// 缩放点指示器，点会缩放变化
    case scalingDots(count: Int, spacing: Int)
    
    /// 音乐波形均衡器，基于声音频率的动态均衡器
    case audioWaveEqualizer(Color, count: Int)
    
    /// 等效器指示器，显示类似音频频率的动态条
    case equalizer(count: Int)
    
    /// 增长弧形指示器，弧形不断增长
    case growingArc(Color, lineWidth: CGFloat)
    
    /// 脉冲圆形指示器，圆形随着时间不断变化
    case pulseCircle
    
    /// 手风琴指示器，多个条形在不同高度之间跳动
    case accordion(count: Int)
    
    /// 渐变指示器，圆形的渐变效果
    case gradient(colors: [Color], lineCap: CGLineCap, lineWidth: CGFloat)
    
    /// TikTok 风格双色重叠刷新加载指示器，支持自定义两个圆的颜色
    case tikTokRefresh(primaryColor: Color = .cyan, secondaryColor: Color = .red, diameter: CGFloat = 20, duration: Double = 0.8)
    
    /// 三角形交换位置的三个圆点
    case threeTriangleSwappingDots(color: Color = .black, triangleHeight: CGFloat = 30)
    
    /// 双方块对角错位旋转循环
    case twoSquares(color: Color = .accentColor,
                    blockSize: CGFloat = 10,
                    offsetDistance: CGFloat = 7,
                    cornerRadius: CGFloat = 2,
                    duration: Double = 1.2)
    
    /// 三方块分步错位滑移指示器
    case threeSquaresShift(
        colors: [Color] = [
            Color(red: 0.56, green: 0.84, blue: 0.12),
            Color(red: 0.18, green: 0.56, blue: 0.76),
            Color(red: 0.92, green: 0.34, blue: 0.18)
        ],
        blockSize: CGFloat = 14,
        spacing: CGFloat = 3,
        cornerRadius: CGFloat = 2,
        stepDuration: Double = 0.5,
        stepInterval: Double = 0.3,
        cyclePause: Double = 0.2
    )
    
    /// 四方块网格协同变化
    case fourSquaresGrid(
        color: Color = .accentColor,
        squareSize: CGFloat = 11,
        spacing: CGFloat = 5,
        duration: Double = 1.4
    )
    
    /// 中心方块与外围 4 个小方块聚散
    case squareOrbitScatter(
        color: Color = .accentColor,
        centerSize: CGFloat = 16,
        outerSize: CGFloat = 6,
        orbitRadius: CGFloat = 13,
        duration: Double = 1.6
    )
    
    /// 中心方块与外围 8 个小方块聚散矩阵
    case squareMatrixScatter(
        color: Color = .accentColor,
        centerSize: CGFloat = 14,
        outerSize: CGFloat = 5,
        scatterDistance: CGFloat = 12,
        duration: Double = 1.5
    )
    /// 螺旋点阵旋转指示器
    case spiralDots(
        color: Color = .accentColor,
        radius: CGFloat = 16,
        dotCount: Int = 18,
        duration: Double = 1.6
    )

    /// 时钟指针旋转指示器
    case clockHandSpinner(
        color: Color = .accentColor,
        size: CGFloat = 28,
        duration: Double = 1.0
    )
}
