//
//  DSLottieModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

/// Configuration of ``DSLottie``.
public struct DSLottieModel {

    let source: DSLottieSource
    let loops: Bool
    let isPlaying: Bool
    let accessibilityLabel: LocalizedStringResource?

    /// Creates an animation configuration.
    ///
    /// - Parameters:
    ///   - source: The bundle file or URL of the animation.
    ///   - loops: Whether it repeats.
    ///   - isPlaying: Whether it is playing.
    ///   - accessibilityLabel: What the animation means. Pass `nil` when it is decorative.
    public init(
        source: DSLottieSource,
        loops: Bool = true,
        isPlaying: Bool = true,
        accessibilityLabel: LocalizedStringResource? = nil
    ) {
        self.source = source
        self.loops = loops
        self.isPlaying = isPlaying
        self.accessibilityLabel = accessibilityLabel
    }
}
