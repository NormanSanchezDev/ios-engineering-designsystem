//
//  DSTypography.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Defines the semantic typography of a design system.
///
/// ## Overview
///
/// Every default is a system text style, so it follows Dynamic Type. Replace only the fonts
/// your brand needs and apply them through ``DSTheme``.
///
/// ```swift
/// let typography = DSTypography(
///     body: .system(.body, design: .rounded),
///     heading: .system(.largeTitle, design: .rounded).bold()
/// )
/// ```
public struct DSTypography: Sendable {

    /// The font of ``DSTextType/displayLarge``.
    public let displayLarge: Font

    /// The font of ``DSTextType/displaySmall``.
    public let displaySmall: Font

    /// Titles of cards and sections inside components.
    public let title: Font

    /// Running text and input content.
    public let body: Font

    /// Labels of buttons and fields.
    public let label: Font

    /// Secondary and supporting text.
    public let caption: Font

    /// The font of ``DSTextType/title``.
    public let heading: Font

    /// The font of ``DSTextType/title2``.
    public let heading2: Font

    /// The font of ``DSTextType/title3``.
    public let heading3: Font

    /// The font of ``DSTextType/footnote``.
    public let footnote: Font

    /// The font of ``DSTextType/overline``.
    public let overline: Font

    /// Creates a typography configuration.
    ///
    /// - Parameters:
    ///   - title: Titles of cards and sections inside components.
    ///   - body: Running text and input content.
    ///   - label: Labels of buttons and fields.
    ///   - caption: Secondary and supporting text.
    ///   - heading: The main heading of a screen.
    ///   - heading2: The heading of a section.
    ///   - heading3: The heading of a subsection.
    ///   - footnote: Notes and legal text.
    ///   - overline: A short label above a heading.
    ///   - displayLarge: The title of a landing screen.
    ///   - displaySmall: The subtitle of a landing screen.
    public init(
        title: Font = .headline,
        body: Font = .body,
        label: Font = .subheadline,
        caption: Font = .caption,
        heading: Font = .title.bold(),
        heading2: Font = .title2.bold(),
        heading3: Font = .title3.bold(),
        footnote: Font = .footnote,
        overline: Font = .caption2,
        displayLarge: Font = .largeTitle.bold(),
        displaySmall: Font = .title.bold()
    ) {
        self.displayLarge = displayLarge
        self.displaySmall = displaySmall
        self.title = title
        self.body = body
        self.label = label
        self.caption = caption
        self.heading = heading
        self.heading2 = heading2
        self.heading3 = heading3
        self.footnote = footnote
        self.overline = overline
    }

    /// Creates the typography of a font family.
    ///
    /// The custom sizes match the default iOS text sizes and scale with Dynamic Type on
    /// every platform. ``DSFont/system`` gives the same result as the default typography.
    ///
    /// - Parameter font: The font family of every semantic style.
    public init(font: DSFont) {
        guard
            let regular = font.regular,
            let semibold = font.semibold,
            let bold = font.bold
        else {
            self.init()
            return
        }

        self.init(
            title: .custom(
                semibold,
                size: DSFontSize.headline,
                relativeTo: .headline
            ),
            body: .custom(
                regular,
                size: DSFontSize.body,
                relativeTo: .body
            ),
            label: .custom(
                regular,
                size: DSFontSize.subheadline,
                relativeTo: .subheadline
            ),
            caption: .custom(
                regular,
                size: DSFontSize.caption,
                relativeTo: .caption
            ),
            heading: .custom(
                bold,
                size: DSFontSize.title,
                relativeTo: .title
            ),
            heading2: .custom(
                bold,
                size: DSFontSize.title2,
                relativeTo: .title2
            ),
            heading3: .custom(
                bold,
                size: DSFontSize.title3,
                relativeTo: .title3
            ),
            footnote: .custom(
                regular,
                size: DSFontSize.footnote,
                relativeTo: .footnote
            ),
            overline: .custom(
                regular,
                size: DSFontSize.caption2,
                relativeTo: .caption2
            ),
            displayLarge: .custom(
                bold,
                size: DSFontSize.displayLarge,
                relativeTo: .largeTitle
            ),
            displaySmall: .custom(
                bold,
                size: DSFontSize.displaySmall,
                relativeTo: .largeTitle
            )
        )
    }
}
