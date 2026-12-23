//
//  DSTextType.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Semantic styles of ``DSText``.
public enum DSTextType: Sendable {

    /// The title of a landing screen. Uses ``DSTypography/displayLarge``.
    case displayLarge

    /// The subtitle of a landing screen. Uses ``DSTypography/displaySmall``.
    case displaySmall

    /// The main heading of a screen. Uses ``DSTypography/heading``.
    case title

    /// The heading of a section. Uses ``DSTypography/heading2``.
    case title2

    /// The heading of a subsection. Uses ``DSTypography/heading3``.
    case title3

    /// Running text. Uses ``DSTypography/body``.
    case body

    /// An emphasized line under a heading. Uses ``DSTypography/title``.
    case headline

    /// Secondary and supporting text. Uses ``DSTypography/caption``.
    case caption

    /// Notes and legal text. Uses ``DSTypography/footnote``.
    case footnote

    /// A short label above a heading. Uses ``DSTypography/overline``.
    case overline

    var isHeader: Bool {
        switch self {
        case .displayLarge, .displaySmall, .title, .title2, .title3, .headline:
            true
        case .body, .caption, .footnote, .overline:
            false
        }
    }

    func font(in typography: DSTypography) -> Font {
        switch self {
        case .displayLarge:
            typography.displayLarge
        case .displaySmall:
            typography.displaySmall
        case .headline:
            typography.title
        case .title:
            typography.heading
        case .title2:
            typography.heading2
        case .title3:
            typography.heading3
        case .body:
            typography.body
        case .caption:
            typography.caption
        case .footnote:
            typography.footnote
        case .overline:
            typography.overline
        }
    }
}
