//
//  ContentView.swift
//  LCActivityIndicatorDemo
//
//  Created by DevLiuSir on 2023/12/17.
//

import SwiftUI

struct ContentView: View {
    
    @State private var isAnimate = false
    
    private let columns = Array(
        repeating: GridItem(.flexible(minimum: 120), spacing: 24),
        count: 3
    )
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 28) {
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .default(count: 8))
                        .frame(width: 36, height: 36)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .threeBallsRotation(.primary, size: 36))
                        .frame(width: 60, height: 44)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .threeBallsTriangle(.primary, size: 36))
                        .frame(width: 48, height: 44)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .threeBallsBouncing(.primary, size: 36, speed: 0.5))
                        .frame(width: 72, height: 44)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .doubleHelix(.primary, size: 80, count: 10))
                        .frame(width: 90, height: 44)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .arcs(count: 3, lineWidth: 2))
                        .frame(width: 36, height: 36)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .rotatingDots(count: 5))
                        .frame(width: 36, height: 36)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .flickeringDots(count: 8))
                        .frame(width: 36, height: 36)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .scalingDots(count: 3, spacing: 2))
                        .frame(width: 64, height: 36)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .audioWaveEqualizer(.primary, count: 6))
                        .frame(width: 56, height: 36)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .equalizer(count: 6))
                        .frame(width: 44, height: 36)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .growingArc(.primary, lineWidth: 5))
                        .frame(width: 36, height: 36)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .pulseCircle)
                        .frame(width: 36, height: 36)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .accordion(count: 5))
                        .frame(width: 44, height: 36)
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .gradient(colors: [.white, .black], lineCap: .round, lineWidth: 6))
                        .frame(width: 36, height: 36)
                }
                indicatorCell {
                    // 默认青色 + 红色
                    LCActivityIndicator(isVisible: $isAnimate, type: .tikTokRefresh())
                }
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .threeTriangleSwappingDots(color: .primary, triangleHeight: 14))
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .twoSquares(color: .primary, blockSize: 20, offsetDistance: 17))
                }
                
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .threeSquaresShift(blockSize: 20, spacing: 5))
                }
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .fourSquaresGrid(color: .blue, squareSize: 20, spacing: 5))
                }
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .squareOrbitScatter(color: .blue, centerSize: 16, outerSize: 10))
                }
                indicatorCell {
                    LCActivityIndicator(isVisible: $isAnimate, type: .squareMatrixScatter(color: .blue, centerSize: 10, outerSize: 10))
                }
                indicatorCell {
                    LCActivityIndicator(
                        isVisible: $isAnimate,
                        type: .spiralDots(color: .blue, radius: 18, dotCount: 20, duration: 1.6)
                    )
                }
                
                indicatorCell {
                    LCActivityIndicator(
                        isVisible: $isAnimate,
                        type: .clockHandSpinner(color: .blue, size: 32, duration: 1.0)
                    )
                }
            }
            .padding(.horizontal, 48)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(nsColor: .windowBackgroundColor))
        .onAppear {
            isAnimate = true
        }
    }
    
    @ViewBuilder
    private func indicatorCell<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        ZStack {
            content()
        }
        .frame(maxWidth: .infinity, minHeight: 84, maxHeight: 84)
        .contentShape(Rectangle())
    }
}

#Preview {
    ContentView()
        .frame(width: 800, height: 900)
}
