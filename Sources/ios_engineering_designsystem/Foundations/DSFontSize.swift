//
//  DSFontSize.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

/// The base point sizes of custom fonts, named after the text style they scale with.
///
/// ## Overview
///
/// Use these sizes when you build a single style of your own, so it matches the rest.
///
/// ```swift
/// let typography = DSTypography(
///     body: .custom("Inter-Regular", size: DSFontSize.body, relativeTo: .body)
/// )
/// ```
public enum DSFontSize: Sendable {

    /// The size of the large display style, which scales with `largeTitle`.
    public static let displayLarge: CGFloat = 40

    #if os(iOS)
    /// The size of the small display style, which scales with `largeTitle`.
    ///
    /// Smaller on iOS, so a subtitle stays clearly below its title on a phone.
    public static let displaySmall: CGFloat = 28
    #else
    /// The size of the small display style, which scales with `largeTitle`.
    public static let displaySmall: CGFloat = 36
    #endif

    /// The size of the `title` text style.
    public static let title: CGFloat = 28

    /// The size of the `title2` text style.
    public static let title2: CGFloat = 22

    /// The size of the `title3` text style.
    public static let title3: CGFloat = 20

    /// The size of the `headline` text style.
    public static let headline: CGFloat = 17

    /// The size of the `body` text style.
    public static let body: CGFloat = 17

    /// The size of the `subheadline` text style.
    public static let subheadline: CGFloat = 15

    /// The size of the `footnote` text style.
    public static let footnote: CGFloat = 13

    /// The size of the `caption` text style.
    public static let caption: CGFloat = 12

    /// The size of the `caption2` text style.
    public static let caption2: CGFloat = 11
}
