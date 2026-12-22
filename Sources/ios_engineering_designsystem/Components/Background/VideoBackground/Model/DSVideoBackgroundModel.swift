//
//  DSVideoBackgroundModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// Configuration of ``DSVideoBackground``.
public struct DSVideoBackgroundModel {

    let source: DSVideoSource
    let loops: Bool
    let scrimOpacity: Double
    let scrimEdge: DSScrimEdge
    let accessibilityLabel: LocalizedStringResource?

    /// Creates a video background configuration.
    ///
    /// - Parameters:
    ///   - source: A bundle file, a Design System video or a URL.
    ///   - loops: Whether it repeats.
    ///   - scrimOpacity: How dark the black fade gets, from 0 to 1. Values outside are clamped.
    ///   - scrimEdge: Where the fade is darkest.
    ///   - accessibilityLabel: Describes the video. `nil` marks it as decorative.
    public init(
        source: DSVideoSource,
        loops: Bool = true,
        scrimOpacity: Double = DSOpacity.mediaScrim,
        scrimEdge: DSScrimEdge = .bottom,
        accessibilityLabel: LocalizedStringResource? = nil
    ) {
        self.source = source
        self.loops = loops
        self.scrimOpacity = min(max(scrimOpacity, 0), 1)
        self.scrimEdge = scrimEdge
        self.accessibilityLabel = accessibilityLabel
    }
}
