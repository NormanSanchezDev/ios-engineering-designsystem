//
//  DSBackground.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// A flat, minimal background with a faint dot grid behind your content.
///
/// ## Overview
///
/// Use `DSBackground` as the root of a screen. It draws a grid of ``DSColors/separator`` dots
/// over ``DSColors/background``, with no gradients and no movement. The background extends
/// under the safe areas; the content respects them.
///
/// ```swift
/// DSBackground {
///     DSText(model: DSTextModel(text: "Welcome", textType: .title))
/// }
/// ```
///
/// ## Accessibility
///
/// The background is decorative and hidden from VoiceOver.
///
/// ## Platforms
///
/// Behaves the same on iOS and macOS.
public struct DSBackground<Content: View>: View {

    private let content: Content

    /// Creates a background behind the content.
    ///
    /// - Parameter content: The views displayed over the background.
    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                DSDotGridBackdrop()
                    .ignoresSafeArea()
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
            }
    }
}

private struct DSDotGridBackdrop: View {

    @Environment(\.dsTheme) private var theme

    var body: some View {
        theme.colors.background
            .overlay {
                Canvas { context, size in
                    context.fill(
                        dots(in: size),
                        with: .color(theme.colors.separator)
                    )
                }
            }
    }

    private func dots(in size: CGSize) -> Path {
        let spacing = DSSpacing.spacing24
        let diameter = DSShapes.borderWidth * 2
        var path = Path()
        for x in stride(
            from: spacing / 2,
            to: size.width,
            by: spacing
        ) {
            for y in stride(
                from: spacing / 2,
                to: size.height,
                by: spacing
            ) {
                path.addEllipse(
                    in: CGRect(
                        x: x,
                        y: y,
                        width: diameter,
                        height: diameter
                    )
                )
            }
        }
        return path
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
