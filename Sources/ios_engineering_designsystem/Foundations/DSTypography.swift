//
//  DSTypography.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Defines the semantic typography of a design system.
///
/// Every default is a system text style, so it follows Dynamic Type.
public struct DSTypography: Sendable {

    /// Titles of cards and sections.
    public let title: Font

    /// Running text and input content.
    public let body: Font

    /// Labels of buttons and fields.
    public let label: Font

    /// Secondary and supporting text.
    public let caption: Font

    /// Creates a typography configuration.
    ///
    /// - Parameters:
    ///   - title: Titles of cards and sections.
    ///   - body: Running text and input content.
    ///   - label: Labels of buttons and fields.
    ///   - caption: Secondary and supporting text.
    public init(
        title: Font = .headline,
        body: Font = .body,
        label: Font = .subheadline,
        caption: Font = .caption
    ) {
        self.title = title
        self.body = body
        self.label = label
        self.caption = caption
    }
}
