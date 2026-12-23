//
//  DSVideoClipView.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 23/12/26.
//

import AVFoundation
import SwiftUI

/// One video of the background: it fades in over the previous one and reports its ending.
struct DSVideoClipView: View {

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var isVisible = false

    let playback: DSVideoPlayback
    let onShown: @MainActor () -> Void
    let onEnding: (@MainActor () -> Void)?

    var body: some View {
        DSVideoLayer(player: playback.player) {
            show()
        }
        .opacity(isVisible ? 1 : 0)
        .task {
            await watchEnding()
        }
    }

    private func show() {
        guard !isVisible else {
            return
        }
        withAnimation(reduceMotion ? nil : DSAnimation.mediaChange) {
            isVisible = true
        } completion: {
            onShown()
        }
    }

    private func watchEnding() async {
        guard let onEnding else {
            return
        }
        let player = playback.player
        let (times, continuation) = AsyncStream.makeStream(of: TimeInterval.self)
        let observer = player.addPeriodicTimeObserver(
            forInterval: CMTime(seconds: 0.1, preferredTimescale: 600),
            queue: .main
        ) { time in
            continuation.yield(time.seconds)
        }
        defer {
            player.removeTimeObserver(observer)
        }
        for await time in times {
            guard let duration = player.currentItem?.duration.seconds else {
                continue
            }
            if DSVideoPlaylist.isEnding(
                time: time,
                duration: duration,
                lead: DSAnimation.mediaChangeDuration
            ) {
                onEnding()
                return
            }
        }
    }
}
