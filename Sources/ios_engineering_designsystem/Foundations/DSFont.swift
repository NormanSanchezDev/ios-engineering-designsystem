//
//  DSFont.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// Defines the font family of a design system.
///
/// ## Overview
///
/// Use ``DSFont/system`` or describe your brand font once and build the typography from it.
/// Every text style keeps following Dynamic Type.
///
/// ```swift
/// extension DSFont {
///
///     static let brand = DSFont(
///         regular: "Inter-Regular",
///         semibold: "Inter-SemiBold",
///         bold: "Inter-Bold"
///     )
/// }
///
/// ContentView()
///     .dsTheme(DSTheme(typography: DSTypography(font: .brand)))
/// ```
///
/// Names are PostScript names. Your app adds the font files and registers them. A name
/// that is not registered falls back to the system font without an error.
public struct DSFont: Sendable {

    /// The face of running text, or `nil` for the system font.
    public let regular: String?

    /// The face of titles, or `nil` for the system font.
    public let semibold: String?

    /// The face of headings, or `nil` for the system font.
    public let bold: String?

    /// The system font.
    public static let system = DSFont()

    /// Creates a custom font family.
    ///
    /// - Parameters:
    ///   - regular: The face of running text.
    ///   - semibold: The face of titles. Uses `bold`, or else `regular`, when `nil`.
    ///   - bold: The face of headings. Uses `regular` when `nil`.
    public init(
        regular: String,
        semibold: String? = nil,
        bold: String? = nil
    ) {
        self.regular = regular
        self.semibold = semibold ?? bold ?? regular
        self.bold = bold ?? regular
    }

    private init() {
        regular = nil
        semibold = nil
        bold = nil
    }
}
