//
//  Colors.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Defines the semantic colors of a design system.
public struct DSColors: Sendable {

    // MARK: - Brand
    public let primary: Color
    public let onPrimary: Color
    public let secondary: Color
    public let accent: Color

    // MARK: - Background & Surface
    public let background: Color
    public let surface: Color
    public let surfaceVariant: Color

    // MARK: - Typography
    public let textPrimary: Color
    public let textSecondary: Color
    public let textTertiary: Color

    // MARK: - Borders
    public let border: Color

    // MARK: - Gradients
    public let gradientStart: Color
    public let gradientEnd: Color

    // MARK: - Semantic
    public let success: Color
    public let warning: Color
    public let error: Color

    public init(
        primary: Color,
        onPrimary: Color,
        secondary: Color,
        accent: Color,
        background: Color,
        surface: Color,
        surfaceVariant: Color,
        textPrimary: Color,
        textSecondary: Color,
        textTertiary: Color,
        border: Color,
        gradientStart: Color,
        gradientEnd: Color,
        success: Color,
        warning: Color,
        error: Color
    ) {
        self.primary = primary
        self.onPrimary = onPrimary
        self.secondary = secondary
        self.accent = accent
        self.background = background
        self.surface = surface
        self.surfaceVariant = surfaceVariant
        self.textPrimary = textPrimary
        self.textSecondary = textSecondary
        self.textTertiary = textTertiary
        self.border = border
        self.gradientStart = gradientStart
        self.gradientEnd = gradientEnd
        self.success = success
        self.warning = warning
        self.error = error
    }
}

#if DEBUG

#Preview("Colors · Light") {
    ColorPalettePreview()
        .dsTheme(DSTheme())
        .preferredColorScheme(.light)
}

#Preview("Colors · Dark") {
    ColorPalettePreview()
        .dsTheme(DSTheme())
        .preferredColorScheme(.dark)
}

#endif
