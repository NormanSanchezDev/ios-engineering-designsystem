//
//  DSBackground.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// An animated ambient background, built from theme color tokens, behind your content.
///
/// ## Overview
///
/// Use `DSBackground` as the root of a screen. It layers ``DSColors/gradientStart`` and
/// ``DSColors/gradientEnd`` over ``DSColors/background`` with two slow radial glows tinted
/// by ``DSColors/primary`` and ``DSColors/accent``. In Dark the second glow
/// uses ``DSColors/gradientEnd``, so both stay in the same hue and the screen does not look muddy. The background extends under the safe
/// areas; the content respects them.
///
/// ```swift
/// DSBackground {
///     DSText(model: DSTextModel(text: "Welcome", textType: .title))
/// }
/// ```
///
/// ## Accessibility
///
/// The background is decorative and hidden from VoiceOver. The glows stay still when
/// Reduce Motion is enabled.
///
/// ## Platforms
///
/// Behaves the same on iOS and macOS.
public struct DSBackground<Content: View>: View {

    private let content: Content

    /// Creates an animated background behind the content.
    ///
    /// - Parameter content: The views displayed over the background.
    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                DSAmbientBackdrop()
                    .ignoresSafeArea()
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
            }
    }
}

private struct DSAmbientBackdrop: View {

    @Environment(\.dsTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var isAnimating = false

    var body: some View {
        ZStack {
            theme.colors.background

            LinearGradient(
                colors: [
                    theme.colors.gradientStart.opacity(gradientStartOpacity),
                    .clear,
                    theme.colors.gradientEnd.opacity(gradientEndOpacity)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            GeometryReader { proxy in
                let size = max(proxy.size.width, proxy.size.height)

                glow(
                    color: theme.colors.primary.opacity(primaryGlowOpacity),
                    diameter: size * 1.15,
                    radius: size * 0.57
                )
                .scaleEffect(isAnimating ? 1.08 : 0.94)
                .offset(
                    x: isAnimating ? size * 0.14 : -size * 0.10,
                    y: isAnimating ? -size * 0.08 : size * 0.08
                )
                .position(
                    x: proxy.size.width * 0.18,
                    y: proxy.size.height * 0.16
                )

                glow(
                    color: secondGlowColor.opacity(accentGlowOpacity),
                    diameter: size * 0.95,
                    radius: size * 0.47
                )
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
        }
        .onAppear {
            setAnimation(!reduceMotion)
        }
        .onDisappear {
            setAnimation(false)
        }
        .onChange(of: reduceMotion) { _, shouldReduce in
            setAnimation(!shouldReduce)
        }
    }

    private var secondGlowColor: Color {
        colorScheme == .dark ? theme.colors.gradientEnd : theme.colors.accent
    }

    private var gradientStartOpacity: Double {
        colorScheme == .dark ? DSOpacity.ambientStartDark : DSOpacity.ambientStartLight
    }

    private var gradientEndOpacity: Double {
        colorScheme == .dark ? DSOpacity.ambientEndDark : DSOpacity.ambientEndLight
    }

    private var primaryGlowOpacity: Double {
        colorScheme == .dark ? DSOpacity.primaryGlowDark : DSOpacity.primaryGlowLight
    }

    private var accentGlowOpacity: Double {
        colorScheme == .dark ? DSOpacity.accentGlowDark : DSOpacity.accentGlowLight
    }

    private func glow(
        color: Color,
        diameter: CGFloat,
        radius: CGFloat
    ) -> some View {
        Circle()
            .fill(
                RadialGradient(
                    colors: [
                        color,
                        color.opacity(DSOpacity.glowFalloff),
                        .clear
                    ],
                    center: .center,
                    startRadius: 0,
                    endRadius: radius
                )
            )
            .frame(width: diameter, height: diameter)
    }

    private func setAnimation(_ active: Bool) {
        if active {
            guard !isAnimating else { return }

            withAnimation(DSAnimation.ambient) {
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
}

#if DEBUG

private struct DSBackgroundPreviewContent: View {

    @State private var taps = 0

    var body: some View {
        DSBackground {
            VStack(alignment: .leading, spacing: DSSpacing.spacing16) {
                DSText(model: DSTextModel(text: "Content over the background", textType: .title))

                Button("Taps: \(taps)") {
                    taps += 1
                }
            }
            .padding(DSSpacing.spacing16)
        }
        .frame(height: DSHeight.carousel)
    }
}

#Preview("Background · Interactive") {
    DSPreviewCanvas {
        DSBackgroundPreviewContent()
    }
}

#Preview("Background · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSBackgroundPreviewContent()
    }
    .dynamicTypeSize(.accessibility3)
    .preferredColorScheme(.dark)
}

#endif
