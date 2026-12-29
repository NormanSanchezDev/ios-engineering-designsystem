//
//  DSVideo.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import AVKit
import SwiftUI

/// Plays a video with the system playback controls.
///
/// ## Overview
///
/// `DSVideo` uses a 16:9 frame with rounded corners and pauses when it leaves the screen.
/// It does not configure the audio session: that is a decision of your app.
///
/// ```swift
/// DSVideo(
///     model: DSVideoModel(
///         url: trailerURL,
///         accessibilityLabel: "Product trailer"
///     )
/// )
/// ```
///
/// ## Accessibility
///
/// The system controls work with VoiceOver. With Reduce Motion enabled the video does not
/// start by itself. Provide captions inside the video when it has speech.
///
/// ## Platforms
///
/// Behaves the same on iOS and macOS.
public struct DSVideo: View {

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var playback: DSVideoPlayback?

    private let model: DSVideoModel

    /// Creates a video player.
    ///
    /// - Parameter model: The video and playback options.
    public init(model: DSVideoModel) {
        self.model = model
    }

    public var body: some View {
        VideoPlayer(player: playback?.player)
            .aspectRatio(DSShapes.bannerRatio, contentMode: .fit)
            .clipShape(.rect(cornerRadius: DSRadius.radius12))
            .accessibilityLabel(Text(model.accessibilityLabel))
            .task(id: model.url) {
                let current = playback?.url == model.url ? playback : nil
                let resolved = current ?? DSVideoPlayback(model: model)
                playback = resolved

                if model.autoplays && !reduceMotion {
                    resolved.player.play()
                }
            }
            .onChange(of: model.isMuted) { _, isMuted in
                playback?.player.isMuted = isMuted
            }
            .onDisappear {
                playback?.player.pause()
            }
    }
}

#if DEBUG

private struct DSVideoPreviewContent: View {

    @State private var isMuted = true

    private let address = "https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_fmp4/master.m3u8"

    var body: some View {
        VStack(spacing: DSSpacing.spacing16) {
            if let url = URL(string: address) {
                DSVideo(
                    model: DSVideoModel(
                        url: url,
                        accessibilityLabel: "Sample stream",
                        isMuted: isMuted
                    )
                )

                DSVideo(
                    model: DSVideoModel(
                        url: url,
                        accessibilityLabel: "Looping sample stream",
                        autoplays: true,
                        loops: true,
                        isMuted: true
                    )
                )
            }

            Toggle("Muted", isOn: $isMuted)
        }
    }
}

#Preview("Video · Interactive") {
    DSPreviewCanvas {
        DSVideoPreviewContent()
    }
}

#Preview("Video · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSVideoPreviewContent()
    }
    .dynamicTypeSize(.accessibility3)
    .preferredColorScheme(.dark)
}

#endif
