//
//  DSTextType.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Semantic styles of ``DSText``.
public enum DSTextType: Sendable {

    /// The main heading of a screen. Uses ``DSTypography/heading``.
    case title

    /// The heading of a section. Uses ``DSTypography/heading2``.
    case title2

    /// The heading of a subsection. Uses ``DSTypography/heading3``.
    case title3

    /// Running text. Uses ``DSTypography/body``.
    case body

    /// Secondary and supporting text. Uses ``DSTypography/caption``.
    case caption

    /// Notes and legal text. Uses ``DSTypography/footnote``.
    case footnote

    /// A short label above a heading. Uses ``DSTypography/overline``.
    case overline

    var isHeader: Bool {
        switch self {
        case .title, .title2, .title3:
            true
        case .body, .caption, .footnote, .overline:
            false
        }
    }

    func font(in typography: DSTypography) -> Font {
        switch self {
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
