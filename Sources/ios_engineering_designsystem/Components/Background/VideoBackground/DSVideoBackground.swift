//
//  DSVideoBackground.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import AVKit
import SwiftUI

/// A full screen muted video with an adjustable black fade, behind your content.
///
/// ## Overview
///
/// Use `DSVideoBackground` as the root of a screen and place the screen inside it: no extra
/// stack is needed. The video extends under the safe areas and the content respects them. The
/// video is cropped, never stretched, has no controls, plays without sound and repeats by
/// default. A black fade keeps the content legible: choose how dark it gets with `scrimOpacity`
/// and where it is strongest with `scrimEdge`. The content is white unless it sets its own
/// `foregroundStyle`.
///
/// ```swift
/// DSVideoBackground(
///     model: DSVideoBackgroundModel(
///         source: .named("intro"),
///         scrimOpacity: 0.6,
///         scrimEdge: .all
///     )
/// ) {
///     DSText(model: DSTextModel(text: "Welcome", textType: .title))
/// }
/// ```
///
/// The video comes from a ``DSVideoSource``: a file in your bundle, one of the
/// ``DSVideoAsset`` videos of the Design System or a URL. A file that does not exist leaves
/// the content over an empty background.
///
/// It does not configure the audio session. For a video with controls and sound use ``DSVideo``.
///
/// ## Accessibility
///
/// The video is decorative unless you pass a label. With Reduce Motion enabled it does not play
/// and shows its first frame. Text over the video must still reach 4.5:1 contrast: raise
/// `scrimOpacity` for bright footage.
///
/// ## Platforms
///
/// Available on iOS and macOS. The video pauses when the view disappears.
public struct DSVideoBackground<Content: View>: View {

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var playback: DSVideoPlayback?

    @State private var aspectRatio = DSShapes.bannerRatio

    private let model: DSVideoBackgroundModel

    private let content: Content

    /// Creates a video background behind the content.
    ///
    /// - Parameters:
    ///   - model: The video, the fade and the accessibility label.
    ///   - content: The views displayed over the video.
    public init(
        model: DSVideoBackgroundModel,
        @ViewBuilder content: () -> Content
    ) {
        self.model = model
        self.content = content()
    }

    public var body: some View {
        content
            .foregroundStyle(DSOpacity.mediaScrimContent)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                backdrop
                    .ignoresSafeArea()
            }
            .task(id: model.source) {
                await start()
            }
            .onDisappear {
                playback?.player.pause()
            }
    }

    private var backdrop: some View {
        Color.clear
            .overlay {
                VideoPlayer(player: playback?.player)
                    .aspectRatio(aspectRatio, contentMode: .fill)
                    .allowsHitTesting(false)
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

    private func start() async {
        guard let url = model.source.url else {
            playback = nil
            return
        }
        let newPlayback = DSVideoPlayback(
            model: DSVideoModel(
                url: url,
                accessibilityLabel: "",
                loops: model.loops,
                isMuted: true
            )
        )
        if let ratio = await DSVideoAspectRatio.ratio(of: url) {
            aspectRatio = ratio
        }
        playback = newPlayback
        if !reduceMotion {
            newPlayback.player.play()
        }
    }
}

extension DSVideoBackground where Content == EmptyView {

    /// Creates a video background with nothing over it.
    ///
    /// - Parameter model: The video, the fade and the accessibility label.
    public init(model: DSVideoBackgroundModel) {
        self.init(model: model) {
            EmptyView()
        }
    }
}

#if DEBUG

private struct DSVideoBackgroundPreviewContent: View {

    @State private var opacity = DSOpacity.mediaScrim
    @State private var edge = DSScrimEdge.bottom
    @State private var source = DSVideoSource.designSystem(.deliverySad)

    private let address = "https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_fmp4/master.m3u8"

    var body: some View {
        DSVideoBackground(
            model: DSVideoBackgroundModel(
                source: source,
                scrimOpacity: opacity,
                scrimEdge: edge
            )
        ) {
            VStack(alignment: .leading, spacing: DSSpacing.spacing12) {
                DSText(model: DSTextModel(text: "Welcome back", textType: .title))
                DSText(model: DSTextModel(text: "Text stays legible over the video.", textType: .body))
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
                Picker("Source", selection: $source) {
                    Text(verbatim: "Design System")
                        .tag(DSVideoSource.designSystem(.deliverySad))
                    if let url = URL(string: address) {
                        Text(verbatim: "Remote")
                            .tag(DSVideoSource.url(url))
                    }
                    Text(verbatim: "Missing")
                        .tag(DSVideoSource.named("missing"))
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

#Preview("DSVideoBackground · Interactive") {
    DSPreviewCanvas {
        DSVideoBackgroundPreviewContent()
    }
}

#Preview("DSVideoBackground · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSVideoBackgroundPreviewContent()
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#endif
