//
//  DSImageBackgroundModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// Configuration of ``DSImageBackground``.
public struct DSImageBackgroundModel {

    let url: URL?
    let scrimOpacity: Double
    let scrimEdge: DSScrimEdge
    let accessibilityLabel: LocalizedStringResource?

    /// Creates an image background configuration.
    ///
    /// - Parameters:
    ///   - url: The image address. `nil` shows only the surface color.
    ///   - scrimOpacity: How dark the black fade gets, from 0 to 1. Values outside are clamped.
    ///   - scrimEdge: Where the fade is darkest.
    ///   - accessibilityLabel: Describes the image. `nil` marks it as decorative.
    public init(
        url: URL?,
        scrimOpacity: Double = DSOpacity.mediaScrim,
        scrimEdge: DSScrimEdge = .bottom,
        accessibilityLabel: LocalizedStringResource? = nil
    ) {
        self.url = url
        self.scrimOpacity = min(max(scrimOpacity, 0), 1)
        self.scrimEdge = scrimEdge
        self.accessibilityLabel = accessibilityLabel
    }
}
