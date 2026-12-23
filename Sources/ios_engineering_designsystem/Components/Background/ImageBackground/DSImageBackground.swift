//
//  DSImageBackground.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// A full screen remote image with an adjustable black fade, behind your content.
///
/// ## Overview
///
/// Use `DSImageBackground` as the root of a screen and place the screen inside it: no extra
/// stack is needed. The image extends under the safe areas and the content respects them. The
/// image is cropped, never stretched. A black fade keeps the content legible: choose how dark
/// it gets with `scrimOpacity` and where it is strongest with `scrimEdge`. The content is white
/// unless it sets its own `foregroundStyle`.
/// The content always uses the dark appearance, so it looks the same in Light and Dark.
///
/// ```swift
/// DSImageBackground(
///     model: DSImageBackgroundModel(
///         url: heroURL,
///         scrimOpacity: 0.7,
///         scrimEdge: .bottom
///     )
/// ) {
///     DSText(model: DSTextModel(text: "Welcome", textType: .title))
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
public struct DSImageBackground<Content: View>: View {

    @Environment(\.dsTheme) private var theme

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let model: DSImageBackgroundModel

    private let content: Content

    /// Creates an image background behind the content.
    ///
    /// - Parameters:
    ///   - model: The image, the fade and the accessibility label.
    ///   - content: The views displayed over the image.
    public init(
        model: DSImageBackgroundModel,
        @ViewBuilder content: () -> Content
    ) {
        self.model = model
        self.content = content()
    }

    public var body: some View {
        content
            .foregroundStyle(DSOpacity.mediaScrimContent)
            .environment(\.colorScheme, .dark)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                backdrop
                    .ignoresSafeArea()
            }
    }

    private var backdrop: some View {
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

extension DSImageBackground where Content == EmptyView {

    /// Creates an image background with nothing over it.
    ///
    /// - Parameter model: The image, the fade and the accessibility label.
    public init(model: DSImageBackgroundModel) {
        self.init(model: model) {
            EmptyView()
        }
    }
}

#if DEBUG

private struct DSImageBackgroundPreviewContent: View {

    @State private var opacity = DSOpacity.mediaScrim
    @State private var edge = DSScrimEdge.bottom
    @State private var address = "https://picsum.photos/1080/1920"

    var body: some View {
        DSImageBackground(
            model: DSImageBackgroundModel(
                url: URL(string: address),
                scrimOpacity: opacity,
                scrimEdge: edge,
                accessibilityLabel: "Sample photo"
            )
        ) {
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
            .padding(DSSpacing.spacing24)
            .frame(maxHeight: .infinity, alignment: .bottom)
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
