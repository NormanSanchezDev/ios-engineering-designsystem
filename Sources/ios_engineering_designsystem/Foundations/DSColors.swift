//
//  DSColors.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Defines the semantic colors of a design system.
///
/// ## Overview
///
/// Components read these colors from ``DSTheme``. Use ``DSColors/standard`` or create your own
/// palette with adaptive colors, so it supports Light and Dark.
public struct DSColors: Sendable {

    // MARK: - Brand

    /// Prominent actions and highlighted icons.
    public let primary: Color

    /// Content placed on ``primary`` or ``error``.
    public let onPrimary: Color

    /// Supporting brand color.
    public let secondary: Color

    /// Emphasis outside of actions.
    public let accent: Color

    // MARK: - Background & Surface

    /// Background of a screen.
    public let background: Color

    /// Background of cards and inputs.
    public let surface: Color

    /// Background of filled cards and image placeholders.
    public let surfaceVariant: Color

    // MARK: - Typography

    /// Main text.
    public let textPrimary: Color

    /// Supporting text and field labels.
    public let textSecondary: Color

    /// Least prominent text.
    public let textTertiary: Color

    // MARK: - Borders

    /// Borders of outlined cards and inputs.
    public let border: Color

    // MARK: - Gradients

    /// First color of a brand gradient.
    public let gradientStart: Color

    /// Last color of a brand gradient.
    public let gradientEnd: Color

    // MARK: - Semantic

    /// A completed operation.
    public let success: Color

    /// A situation that needs attention.
    public let warning: Color

    /// Failures and destructive actions.
    public let error: Color

    /// Creates a palette. Every parameter fills the property of the same name.
    ///
    /// - Parameters:
    ///   - primary: Prominent actions and highlighted icons.
    ///   - onPrimary: Content placed on `primary` or `error`.
    ///   - secondary: Supporting brand color.
    ///   - accent: Emphasis outside of actions.
    ///   - background: Background of a screen.
    ///   - surface: Background of cards and inputs.
    ///   - surfaceVariant: Background of filled cards and image placeholders.
    ///   - textPrimary: Main text.
    ///   - textSecondary: Supporting text and field labels.
    ///   - textTertiary: Least prominent text.
    ///   - border: Borders of outlined cards and inputs.
    ///   - gradientStart: First color of a brand gradient.
    ///   - gradientEnd: Last color of a brand gradient.
    ///   - success: A completed operation.
    ///   - warning: A situation that needs attention.
    ///   - error: Failures and destructive actions.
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
