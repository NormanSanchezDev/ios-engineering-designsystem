//
//  DSLottie.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Lottie
import SwiftUI

/// Displays a Lottie animation from a bundle or a URL.
///
/// ## Overview
///
/// `DSLottie` scales the animation to fit the space you give it. It shows progress while
/// loading and a symbol if the animation cannot be read. Resuming after a pause restarts
/// the animation.
///
/// ```swift
/// DSLottie(model: DSLottieModel(source: .named("success"), loops: false))
///     .frame(height: DSHeight.thumbnail)
/// ```
///
/// ## Accessibility
///
/// Without a label the animation is hidden from VoiceOver. With Reduce Motion enabled it
/// does not play and shows its last frame.
///
/// ## Platforms
///
/// Behaves the same on iOS and macOS.
public struct DSLottie: View {

    @Environment(\.dsTheme) private var theme

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var source: LottieAnimationSource?
    @State private var hasFailed = false

    private let model: DSLottieModel

    /// Creates an animation view.
    ///
    /// - Parameter model: The source and playback options.
    public init(model: DSLottieModel) {
        self.model = model
    }

    public var body: some View {
        content
            .accessibilityElement()
            .accessibilityLabel(model.accessibilityLabel.map { Text($0) } ?? Text(verbatim: ""))
            .accessibilityAddTraits(.isImage)
            .accessibilityHidden(model.accessibilityLabel == nil)
            .task(id: model.source) {
                source = nil
                hasFailed = false
                source = await model.source.load()
                hasFailed = source == nil && !Task.isCancelled
            }
    }

    @ViewBuilder
    private var content: some View {
        switch source {
        case let .lottieAnimation(animation):
            player(LottieView(animation: animation), size: animation.size)
        case let .dotLottieFile(file):
            player(LottieView(dotLottieFile: file), size: file.animations.first?.animation.size)
        case nil where hasFailed:
            Image(systemName: "exclamationmark.triangle")
                .foregroundStyle(theme.colors.textTertiary)
        case nil:
            ProgressView()
        @unknown default:
            ProgressView()
        }
    }

    private func player(_ view: LottieView<EmptyView>, size: CGSize?) -> some View {
        view
            .playbackMode(playbackMode)
            .resizable()
            .aspectRatio(size.map { $0.width / $0.height }, contentMode: .fit)
    }

    private var playbackMode: LottiePlaybackMode {
        if reduceMotion {
            .paused(at: .progress(1))
        } else if model.isPlaying {
            .playing(
                .fromProgress(
                    0,
                    toProgress: 1,
                    loopMode: model.loops ? .loop : .playOnce
                )
            )
        } else {
            .paused(at: .currentFrame)
        }
    }
}

#if DEBUG

private struct DSLottiePreviewContent: View {

    @State private var isPlaying = true
    @State private var loops = true
    @State private var isBroken = false

    var body: some View {
        VStack(spacing: DSSpacing.spacing16) {
            DSLottie(
                model: DSLottieModel(
                    source: .named(isBroken ? "Missing" : "DSPreviewPulse", bundle: .module),
                    loops: loops,
                    isPlaying: isPlaying,
                    accessibilityLabel: "Pulsing circle"
                )
            )
            .frame(height: DSHeight.thumbnail)

            Toggle("Playing", isOn: $isPlaying)
            Toggle("Loops", isOn: $loops)
            Toggle("Broken source", isOn: $isBroken)
        }
    }
}

#Preview("Lottie · Interactive") {
    DSPreviewCanvas {
        DSLottiePreviewContent()
    }
}

#Preview("Lottie · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSLottiePreviewContent()
    }
    .dynamicTypeSize(.accessibility3)
    .preferredColorScheme(.dark)
}

#endif
