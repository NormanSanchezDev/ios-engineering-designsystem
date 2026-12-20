//
//  DSVideoModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

/// Configuration of ``DSVideo``.
public struct DSVideoModel {

    let url: URL
    let accessibilityLabel: LocalizedStringResource
    let autoplays: Bool
    let loops: Bool
    let isMuted: Bool

    /// Creates a video configuration.
    ///
    /// - Parameters:
    ///   - url: A remote or local video.
    ///   - accessibilityLabel: What the video shows, read by VoiceOver.
    ///   - autoplays: Whether it starts when it appears.
    ///   - loops: Whether it repeats.
    ///   - isMuted: Whether it plays without sound.
    public init(
        url: URL,
        accessibilityLabel: LocalizedStringResource,
        autoplays: Bool = false,
        loops: Bool = false,
        isMuted: Bool = false
    ) {
        self.url = url
        self.accessibilityLabel = accessibilityLabel
        self.autoplays = autoplays
        self.loops = loops
        self.isMuted = isMuted
    }
}
