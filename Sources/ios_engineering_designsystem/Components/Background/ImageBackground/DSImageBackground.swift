//
//  DSImageBackground.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// A full screen remote image with an adjustable black fade, to put content on top.
///
/// ## Overview
///
/// Use `DSImageBackground` behind a screen. The image fills the space and is cropped, never
/// stretched. A black fade keeps the content above it legible: choose how dark it gets with
/// `scrimOpacity` and where it is strongest with `scrimEdge`.
///
/// ```swift
/// ZStack {
///     DSImageBackground(
///         model: DSImageBackgroundModel(
///             url: heroURL,
///             scrimOpacity: 0.7,
///             scrimEdge: .bottom
///         )
///     )
///     DSText(model: DSTextModel(text: "Welcome", textType: .title))
///         .foregroundStyle(.white)
/// }
/// ```
///
/// ## Accessibility
///
/// With a label, VoiceOver reads the image. Without one it is decorative and hidden. Text over
/// the image must still reach 4.5:1 contrast: raise `scrimOpacity` for bright photos, and check
/// the result in Light and Dark.
///
/// ## Platforms
///
/// Available on iOS and macOS. Loading follows `AsyncImage`, so it has no configurable cache.
public struct DSImageBackground: View {

    @Environment(\.dsTheme) private var theme

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let model: DSImageBackgroundModel

    /// Creates an image background.
    ///
    /// - Parameter model: The image, the fade and the accessibility label.
    public init(model: DSImageBackgroundModel) {
        self.model = model
    }

    public var body: some View {
        theme.colors.surfaceVariant
            .overlay {
                remoteImage
            }
            .overlay {
                DSBackgroundScrim(
                    opacity: model.scrimOpacity,
                    edge: model.scrimEdge
                )
            }
            .clipped()
            .ignoresSafeArea()
            .accessibilityElement()
            .accessibilityLabel(model.accessibilityLabel.map { Text($0) } ?? Text(verbatim: ""))
            .accessibilityAddTraits(.isImage)
            .accessibilityHidden(model.accessibilityLabel == nil)
    }

    private var transaction: Transaction {
        Transaction(animation: reduceMotion ? nil : DSAnimation.standard)
    }

    private var remoteImage: some View {
        AsyncImage(url: model.url, transaction: transaction) { phase in
            if let image = phase.image {
                image
                    .resizable()
                    .scaledToFill()
            }
        }
    }
}

#if DEBUG

private struct DSImageBackgroundPreviewContent: View {

    @State private var opacity = DSOpacity.mediaScrim
    @State private var edge = DSScrimEdge.bottom
    @State private var address = "https://picsum.photos/1080/1920"

    var body: some View {
        ZStack(alignment: .bottom) {
            DSImageBackground(
                model: DSImageBackgroundModel(
                    url: URL(string: address),
                    scrimOpacity: opacity,
                    scrimEdge: edge,
                    accessibilityLabel: "Sample photo"
                )
            )
            VStack(alignment: .leading, spacing: DSSpacing.spacing12) {
                DSText(model: DSTextModel(text: "Welcome back", textType: .title))
                DSText(model: DSTextModel(text: "Text stays legible over the photo.", textType: .body))
                Slider(value: $opacity, in: 0...1)
                Picker("Edge", selection: $edge) {
                    Text(verbatim: "Top")
                        .tag(DSScrimEdge.top)
                    Text(verbatim: "Bottom")
                        .tag(DSScrimEdge.bottom)
                    Text(verbatim: "All")
                        .tag(DSScrimEdge.all)
                }
                .pickerStyle(.segmented)
                Picker("Source", selection: $address) {
                    Text(verbatim: "Photo")
                        .tag("https://picsum.photos/1080/1920")
                    Text(verbatim: "Broken")
                        .tag("https://invalid.invalid/missing.png")
                }
                .pickerStyle(.segmented)
            }
            .foregroundStyle(DSOpacity.mediaScrimContent)
            .padding(DSSpacing.spacing24)
        }
        .frame(height: DSHeight.carousel * 1.5)
        .clipShape(.rect(cornerRadius: DSRadius.radius12))
    }
}

#Preview("DSImageBackground · Interactive") {
    DSPreviewCanvas {
        DSImageBackgroundPreviewContent()
    }
}

#Preview("DSImageBackground · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSImageBackgroundPreviewContent()
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#endif
