//
//  ThreeTriangleSwapingDots.swift
//  LoadingAnimation
//
//  Created by DevLiuSir on 2024/5/29.
//

import SwiftUI


/// 三角形交换的三个圆点
struct ThreeTriangleSwapingDots: View {
    
    /// 圆点位置数组
    @State private var dotPositions: [CGPoint] = [
        CGPoint(x: 0, y: 0),
        CGPoint(x: 0, y: 0),
        CGPoint(x: 0, y: 0)
    ]
    
    /// 圆点颜色, 默认：黑色
    @State var dotColor: Color = .black
    
    /// 三角形高度
    @State var triangleHeight: CGFloat = 30
    
    //MARK: - body
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ForEach(0..<3, id: \.self) { index in
                    Circle()
                        .fill(dotColor)
                        .frame(height: triangleHeight)
                        .position(dotPositions[index])
                }
            }
            .onAppear {
                setupInitialDotPositions(with: geometry)
                startAnimation()
            }
        }
    }
}


//MARK: - Configure
extension ThreeTriangleSwapingDots {
    /// 设置初始圆点位置
    /// - Parameter geometry: 几何信息
    private func setupInitialDotPositions(with geometry: GeometryProxy) {
        let centerX = geometry.size.width / 2
        let centerY = geometry.size.height / 2 - 20
        
        // 将初始位置设置为屏幕中间
        dotPositions[0] = CGPoint(x: centerX, y: centerY - triangleHeight)
        dotPositions[1] = CGPoint(x: centerX - triangleHeight, y: centerY + triangleHeight)
        dotPositions[2] = CGPoint(x: centerX + triangleHeight, y: centerY + triangleHeight)
    }
    
    /// 启动动画
    private func startAnimation() {
        // 在相反方向开始旋转动画
        withAnimation(Animation.easeInOut(duration: 0.7).repeatForever(autoreverses: false)) {
            let temp = dotPositions[2]
            dotPositions[2] = dotPositions[1]
            dotPositions[1] = dotPositions[0]
            dotPositions[0] = temp
        }
    }
}
