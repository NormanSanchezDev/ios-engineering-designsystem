//
//  DSVideoLayer.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 23/12/26.
//

import AVFoundation
import SwiftUI

/// Draws the frames of a player, filling its space without controls.
///
/// SwiftUI's `VideoPlayer` does not report when a frame can be displayed, which a crossfade
/// needs to avoid a black flash, so this wraps `AVPlayerLayer`.
struct DSVideoLayer {

    let player: AVPlayer
    let onReady: @MainActor () -> Void

    final class Coordinator {
        var observation: NSKeyValueObservation?
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    private func connect(
        _ layer: AVPlayerLayer,
        coordinator: Coordinator
    ) {
        layer.player = player
        layer.videoGravity = .resizeAspectFill
        let onReady = onReady
        coordinator.observation = layer.observe(\.isReadyForDisplay, options: [.initial, .new]) { _, change in
            guard change.newValue == true else {
                return
            }
            Task { @MainActor in
                onReady()
            }
        }
    }
}

#if os(macOS)

extension DSVideoLayer: NSViewRepresentable {

    func makeNSView(context: Context) -> NSView {
        let view = NSView()
        let layer = AVPlayerLayer()
        view.layer = layer
        view.wantsLayer = true
        connect(layer, coordinator: context.coordinator)
        return view
    }

    func updateNSView(_ view: NSView, context: Context) {}
}

#else

extension DSVideoLayer: UIViewRepresentable {

    func makeUIView(context: Context) -> DSPlayerLayerView {
        let view = DSPlayerLayerView()
        view.isUserInteractionEnabled = false
        connect(view.playerLayer, coordinator: context.coordinator)
        return view
    }

    func updateUIView(_ view: DSPlayerLayerView, context: Context) {}
}

#endif
