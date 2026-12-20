//
//  DSVideoBackground.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import AVKit
import SwiftUI

/// A full screen muted video with an adjustable black fade, to put content on top.
///
/// ## Overview
///
/// Use `DSVideoBackground` behind a screen. The video fills the space and is cropped, never
/// stretched, and has no controls. It plays without sound and repeats by default. A black fade
/// keeps the content above it legible: choose how dark it gets with `scrimOpacity` and where
/// it is strongest with `scrimEdge`.
///
/// ```swift
/// ZStack {
///     DSVideoBackground(
///         model: DSVideoBackgroundModel(
///             url: loopURL,
///             scrimOpacity: 0.6,
///             scrimEdge: .all
///         )
///     )
///     DSText(model: DSTextModel(text: "Welcome", textType: .title))
///         .foregroundStyle(.white)
/// }
/// ```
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
public struct DSVideoBackground: View {

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var playback: DSVideoPlayback?

    @State private var aspectRatio = DSShapes.bannerRatio

    private let model: DSVideoBackgroundModel

    /// Creates a video background.
    ///
    /// - Parameter model: The video, the fade and the accessibility label.
    public init(model: DSVideoBackgroundModel) {
        self.model = model
    }

    public var body: some View {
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
            .ignoresSafeArea()
            .accessibilityElement()
            .accessibilityLabel(model.accessibilityLabel.map { Text($0) } ?? Text(verbatim: ""))
            .accessibilityAddTraits(.isImage)
            .accessibilityHidden(model.accessibilityLabel == nil)
            .task(id: model.url) {
                await start()
            }
            .onDisappear {
                playback?.player.pause()
            }
    }

    private func start() async {
        let newPlayback = DSVideoPlayback(
            model: DSVideoModel(
                url: model.url,
                accessibilityLabel: "",
                loops: model.loops,
                isMuted: true
            )
        )
        if let ratio = await DSVideoAspectRatio.ratio(of: model.url) {
            aspectRatio = ratio
        }
        playback = newPlayback
        if !reduceMotion {
            newPlayback.player.play()
        }
    }
}

#if DEBUG

private struct DSVideoBackgroundPreviewContent: View {

    @State private var opacity = DSOpacity.mediaScrim
    @State private var edge = DSScrimEdge.bottom

    private let address = "https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_fmp4/master.m3u8"

    var body: some View {
        ZStack(alignment: .bottom) {
            if let url = URL(string: address) {
                DSVideoBackground(
                    model: DSVideoBackgroundModel(
                        url: url,
                        scrimOpacity: opacity,
                        scrimEdge: edge
                    )
                )
            }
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
            }
            .foregroundStyle(DSOpacity.mediaScrimContent)
            .padding(DSSpacing.spacing24)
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
