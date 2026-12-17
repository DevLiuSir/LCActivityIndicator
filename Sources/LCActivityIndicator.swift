//
//  LCActivityIndicator.swift
//  LCActivityIndicator
//
//  Created by DevLiuSir on 2020/3/26.
//

import SwiftUI


/// 活动指示器
public struct LCActivityIndicator: View {
    
    /// 控制视图是否可见
    @Binding var isVisible: Bool
    
    /// 指示器类型
    var type: LCIndicatorType
    
    /// 初始化，传入视图可见状态绑定和指示器类型
    public init(isVisible: Binding<Bool>, type: LCIndicatorType) {
        _isVisible = isVisible
        self.type = type
    }
    
    /// 根据 `isVisible` 值来显示或隐藏指示器
    public var body: some View {
        if isVisible {
            indicator
        } else {
            EmptyView()
        }
    }
    
    // MARK: - 私有视图
    
    /// 根据类型返回对应的指示器视图
    private var indicator: some View {
        Group {
            switch type {
                /// 默认样式指示器
            case .default(let count):
                DefaultIndicatorView(count: count)
                /// 三球环绕旋转动画
            case .threeBallsRotation(let color, let size):
                LoadingThreeBallsRotation(color: color, size: size)
                /// 三球构成三角形旋转动画
            case .threeBallsTriangle(let color, let size):
                LoadingThreeBallsTriangle(color: color, size: size)
                /// 三球上下弹跳动画
            case .threeBallsBouncing(let color, let size, let speed):
                LoadingThreeBallsBouncing(color: color, size: size, speed: speed)
                /// 双螺旋加载动画
            case .doubleHelix(let color, let size, let count):
                LoadingDoubleHelix(color: color, size: size, count: count)
                /// 多段弧形加载指示器
            case .arcs(let count, let lineWidth):
                ArcsIndicatorView(count: count, lineWidth: lineWidth)
                /// 圆点循环旋转指示器
            case .rotatingDots(let count):
                RotatingDotsIndicatorView(count: count)
                /// 圆点明暗闪烁指示器
            case .flickeringDots(let count):
                FlickeringDotsIndicatorView(count: count)
                /// 圆点缩放动画指示器
            case .scalingDots(let count, let spacing):
                ScalingDotsIndicatorView(count: count, spacing: spacing)
                /// 音频波形均衡器样式
            case .audioWaveEqualizer(let color, let count):
                AudioWaveEqualizer(count: count, color: color)
                /// 均衡器柱状跳动指示器
            case .equalizer(let count):
                EqualizerIndicatorView(count: count)
                /// 圆弧逐步增长指示器
            case .growingArc(let color, let lineWidth):
                GrowingArcIndicatorView(color: color, lineWidth: lineWidth)
                /// 圆形脉冲扩散指示器
            case .pulseCircle:
                PulseCircleIndicatorView()
                /// 手风琴伸缩动画指示器
            case .accordion(let count):
                AccordionView(count: count)
                /// 渐变圆弧旋转指示器
            case .gradient(let colors, let lineCap, let lineWidth):
                GradientIndicatorView(colors: colors, lineCap: lineCap, lineWidth: lineWidth)
                /// TikTok 风格刷新动画指示器
            case .tikTokRefresh(let primaryColor, let secondaryColor, let diameter, let duration):
                TikTokRefreshIndicatorView(primaryColor: primaryColor, secondaryColor: secondaryColor,
                                           circleDiameter: diameter,
                                           animationDuration: duration)
                /// 三点沿三角形路径交换位置动画
            case .threeTriangleSwappingDots(let color, let triangleHeight):
                ThreeTriangleSwapingDots(dotColor: color, triangleHeight: triangleHeight)
                /// 两个方块对角错位循环旋转
            case .twoSquares(let color, let blockSize, let offsetDistance, let cornerRadius, let duration):
                TwoSquaresView(
                    color: color,
                    blockSize: blockSize,
                    offsetDistance: offsetDistance,
                    cornerRadius: cornerRadius,
                    duration: duration)
                /// 三个方块依次偏移移动动画
            case .threeSquaresShift(let colors,let blockSize,let spacing,
                                    let cornerRadius, let stepDuration, let stepInterval, let cyclePause):
                ThreeSquaresShiftIndicatorView(
                    colors: colors,
                    blockSize: blockSize,
                    spacing: spacing,
                    cornerRadius: cornerRadius,
                    stepDuration: stepDuration,
                    stepInterval: stepInterval,
                    cyclePause: cyclePause
                )
                /// 四格网格方块加载动画
            case .fourSquaresGrid(let color, let squareSize, let spacing, let duration):
                FourSquaresGridView(
                    color: color,
                    squareSize: squareSize,
                    spacing: spacing,
                    duration: duration
                )
                /// 方块沿轨道离散扩散动画
            case .squareOrbitScatter(let color, let centerSize, let outerSize, let orbitRadius, let duration):
                SquareOrbitScatterView(
                    color: color,
                    centerSize: centerSize,
                    outerSize: outerSize,
                    orbitRadius: orbitRadius,
                    duration: duration
                )
                /// 矩阵方块向外扩散散开动画
            case .squareMatrixScatter(let color, let centerSize, let outerSize, let scatterDistance, let duration):
                SquareMatrixScatterView(
                    color: color,
                    centerSize: centerSize,
                    outerSize: outerSize,
                    scatterDistance: scatterDistance,
                    duration: duration
                )
                /// 螺旋圆点旋转加载动画
            case .spiralDots(let color, let radius, let dotCount, let duration):
                SpiralDotsView(
                    color: color,
                    radius: radius,
                    dotCount: dotCount,
                    duration: duration
                )
                /// 时钟指针式旋转加载指示器
            case .clockHandSpinner(let color, let size, let duration):
                ClockHandSpinnerView(
                    color: color,
                    size: size,
                    duration: duration
                )
            }
        }
    }
}
