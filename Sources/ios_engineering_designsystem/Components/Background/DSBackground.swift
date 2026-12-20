//
//  DSBackground.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// Subtle animated ambient background built from ``DSTheme`` color tokens.
///
/// ## Overview
///
/// Place `DSBackground` behind screen content in a `ZStack` or inside `.background`.
/// It layers ``DSColors/gradientStart`` and ``DSColors/gradientEnd`` over
/// ``DSColors/background`` with two slow-moving radial glows tinted by
/// ``DSColors/primary`` and ``DSColors/accent``.
///
/// Animations pause automatically when Reduce Motion is enabled.
public struct DSBackground<Content: View>: View {
    @Environment(\.dsTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var isAnimating = false
    let content: Content

    /// Creates the default animated design system background.
    public init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content()
    }

    public var body: some View {
        let colors = theme.colors

        ZStack {
            colors.background

            LinearGradient(
                colors: [
                    colors.gradientStart.opacity(gradientStartOpacity),
                    .clear,
                    colors.gradientEnd.opacity(gradientEndOpacity)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            GeometryReader { proxy in
                let size = max(proxy.size.width, proxy.size.height)

                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                colors.primary.opacity(primaryGlowOpacity),
                                .clear
                            ],
                            center: .center,
                            startRadius: 0,
                            endRadius: size * 0.57
                        )
                    )
                    .frame(width: size * 1.15, height: size * 1.15)
                    .scaleEffect(isAnimating ? 1.08 : 0.94)
                    .offset(
                        x: isAnimating ? size * 0.14 : -size * 0.10,
                        y: isAnimating ? -size * 0.08 : size * 0.08
                    )
                    .position(
                        x: proxy.size.width * 0.18,
                        y: proxy.size.height * 0.16
                    )

                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                colors.accent.opacity(accentGlowOpacity),
                                .clear
                            ],
                            center: .center,
                            startRadius: 0,
                            endRadius: size * 0.47
                        )
                    )
                    .frame(width: size * 0.95, height: size * 0.95)
                    .scaleEffect(isAnimating ? 0.94 : 1.08)
                    .offset(
                        x: isAnimating ? -size * 0.12 : size * 0.10,
                        y: isAnimating ? size * 0.10 : -size * 0.08
                    )
                    .position(
                        x: proxy.size.width * 0.84,
                        y: proxy.size.height * 0.82
                    )
            }
            content
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
        .allowsHitTesting(false)
        .onAppear {
            setAnimation(true)
        }
        .onDisappear {
            setAnimation(false)
        }
        .onChange(of: reduceMotion) { _, shouldReduce in
            setAnimation(!shouldReduce)
        }
    }

    // MARK: - Animation
    private func setAnimation(_ active: Bool) {
        if active {
            guard !reduceMotion, !isAnimating else { return }
            withAnimation(.easeInOut(duration: 14).repeatForever(autoreverses: true)) {
                isAnimating = true
            }
        } else {
            var transaction = Transaction()
            transaction.disablesAnimations = true
            withTransaction(transaction) {
                isAnimating = false
            }
        }
    }

    // MARK: - Adaptive Opacities
    private var gradientStartOpacity: Double {
        colorScheme == .dark ? 0.07 : 0.05
    }

    private var gradientEndOpacity: Double {
        colorScheme == .dark ? 0.32 : 0.08
    }

    private var primaryGlowOpacity: Double {
        colorScheme == .dark ? 0.18 : 0.10
    }

    private var accentGlowOpacity: Double {
        colorScheme == .dark ? 0.10 : 0.06
    }
}

#if DEBUG

#Preview("Background · Light") {
    let title = LoremGenerator().generate(numberOfWords: 12)
    let body = LoremGenerator().generate(numberOfWords: 100)
    
    DSBackground() {
        VStack(alignment: .leading) {
            DSText(
                model: .init(
                    text: LocalizedStringResource(
                        stringLiteral: title
                    ),
                    textType: .title
                )
            )
            .padding(.bottom, DSSpacing.spacing16)
            DSText(model:
                    .init(
                        text: LocalizedStringResource(
                            stringLiteral: body
                        ),
                        textType: .body)
            )
        }
        .padding(.horizontal, DSSpacing.spacing16)
    }
    .dsTheme(DSTheme())
    .preferredColorScheme(.light)
}

#Preview("Background · Dark") {
    DSBackground() {
        
    }
    .dsTheme(DSTheme())
    .preferredColorScheme(.dark)
}

#endif
