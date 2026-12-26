//
//  DSVideoBackground.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import AVFoundation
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
/// The content always uses the dark appearance, so it looks the same in Light and Dark.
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
/// ## Several videos
///
/// Pass ``DSVideoSource/designSystemFor(_:)`` to show videos one after another. Each one fades in
/// over the previous one shortly before it ends. With `loops` the first video follows the last
/// one; without it the last video stays on screen.
///
/// ```swift
/// DSVideoBackground(
///     model: DSVideoBackgroundModel(
///         source: .designSystemFor([.foodVideo1, .drinks, .mandado])
///     )
/// )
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
/// and shows the first frame of the first video. Text over the video must still reach 4.5:1 contrast: raise
/// `scrimOpacity` for bright footage.
///
/// ## Platforms
///
/// Available on iOS and macOS. The video pauses when the view disappears.
public struct DSVideoBackground<Content: View>: View {

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var clips: [DSVideoClip] = []

    @State private var startedSource: DSVideoSource?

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
            .environment(\.colorScheme, .dark)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                backdrop
                    .ignoresSafeArea()
            }
            .task(id: model.source) {
                start()
            }
            .onChange(of: reduceMotion) { _, shouldReduce in
                for clip in clips {
                    if shouldReduce {
                        clip.playback.player.pause()
                    } else {
                        clip.playback.player.play()
                    }
                }
            }
            .onDisappear {
                for clip in clips {
                    clip.playback.player.pause()
                }
            }
    }

    private var backdrop: some View {
        Color.clear
            .overlay {
                ZStack {
                    ForEach(clips) { clip in
                        DSVideoClipView(
                            playback: clip.playback,
                            onShown: { removeClips(before: clip) },
                            onEnding: playlist.index(after: clip.index).map { next -> @MainActor () -> Void in
                                { show(next) }
                            }
                        )
                    }
                }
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

    private var playlist: DSVideoPlaylist {
        DSVideoPlaylist(
            urls: model.source.urls,
            loops: model.loops
        )
    }

    private func start() {
        guard startedSource != model.source || clips.isEmpty else {
            resume()
            return
        }
        startedSource = model.source
        clips = []
        show(0)
    }

    private func resume() {
        guard !reduceMotion else {
            return
        }
        for clip in clips {
            clip.playback.player.play()
        }
    }

    private func show(_ index: Int) {
        let urls = playlist.urls
        guard urls.indices.contains(index) else {
            return
        }
        let playback = DSVideoPlayback(
            model: DSVideoModel(
                url: urls[index],
                accessibilityLabel: "",
                loops: model.loops && urls.count == 1,
                isMuted: true
            )
        )
        clips.append(
            DSVideoClip(
                id: (clips.last?.id ?? 0) + 1,
                index: index,
                playback: playback
            )
        )
        if !reduceMotion {
            playback.player.play()
        }
    }

    private func removeClips(before clip: DSVideoClip) {
        for old in clips where old.id < clip.id {
            old.playback.player.pause()
        }
        clips.removeAll { $0.id < clip.id }
    }
}

private struct DSVideoClip: Identifiable {

    let id: Int
    let index: Int
    let playback: DSVideoPlayback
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

    @State private var opacity = DSOpacity.darkness
    @State private var edge = DSScrimEdge.all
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
                    Text(verbatim: "Playlist")
                        .tag(
                            DSVideoSource.designSystemFor([
                                .foodVideo1,
                                .drinks,
                                .mandado
                            ])
                        )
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
