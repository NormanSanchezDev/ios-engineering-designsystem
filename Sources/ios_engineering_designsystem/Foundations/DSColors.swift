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
///
/// The palette follows the roles Apple describes for system colors: a hierarchy of
/// backgrounds, a hierarchy of labels, fills, separators, a tint and a set of status colors.
///
/// ## Contrast
///
/// Every `on` color is meant to be drawn over the color it is named after, and every pair
/// must reach a contrast ratio of at least 4.5:1 for text.
///
/// | Content | Place it on |
/// |---|---|
/// | ``onPrimary`` | ``primary`` |
/// | ``onPrimaryContainer`` | ``primaryContainer`` |
/// | ``onSecondary`` | ``secondary`` |
/// | ``onSecondaryContainer`` | ``secondaryContainer`` |
/// | ``onAccent`` | ``accent`` |
/// | ``onAccentContainer`` | ``accentContainer`` |
/// | ``onSuccess``, ``onWarning``, ``onError``, ``onInfo`` | Their status color |
/// | ``success``, ``warning``, ``error``, ``info`` | Their `Container` color, or ``surface`` |
/// | ``textPrimary``, ``textSecondary``, ``textTertiary`` | ``background``, ``surface``, ``surfaceVariant``, ``surfaceElevated`` |
/// | ``link`` | ``background``, ``surface`` |
///
/// ``textDisabled`` and ``separator`` are decorative and exempt from the ratio. ``border`` keeps
/// at least 3:1 against ``surface``, so the edge of a control is visible.
///
/// Never convey a state with color alone. When
/// `accessibilityDifferentiateWithoutColor` is on, add a symbol or a label.
public struct DSColors: Sendable {

    // MARK: - Brand

    /// Prominent actions, selection and highlighted icons.
    public let primary: Color

    /// Content placed on ``primary``.
    public let onPrimary: Color

    /// Tinted fill for selected or highlighted elements, such as chips and badges.
    public let primaryContainer: Color

    /// Content placed on ``primaryContainer``.
    public let onPrimaryContainer: Color

    /// Supporting brand color for less prominent actions.
    public let secondary: Color

    /// Content placed on ``secondary``.
    public let onSecondary: Color

    /// Emphasis outside of actions, as a fill. Draw ``onAccent`` over it.
    public let accent: Color

    // MARK: - Background & Surface

    /// Background of a screen.
    public let background: Color

    /// Background of cards and inputs.
    public let surface: Color

    /// Background of filled cards and image placeholders.
    public let surfaceVariant: Color

    /// Background of content that floats above the screen, such as dialogs, popovers and sheets.
    ///
    /// In Dark it is lighter than ``surface``, so elevation stays visible.
    public let surfaceElevated: Color

    // MARK: - Typography

    /// Main text.
    public let textPrimary: Color

    /// Supporting text and field labels.
    public let textSecondary: Color

    /// Least prominent text.
    public let textTertiary: Color

    /// Text and icons of disabled controls.
    public let textDisabled: Color

    /// Tappable inline text.
    public let link: Color

    // MARK: - Borders

    /// Edges of controls, such as inputs. It keeps 3:1 against ``surface``.
    public let border: Color

    /// Dividers and the decorative edge of cards.
    public let separator: Color

    // MARK: - Gradients

    /// First color of a brand gradient.
    public let gradientStart: Color

    /// Last color of a brand gradient.
    public let gradientEnd: Color

    // MARK: - Status

    /// A completed operation.
    public let success: Color

    /// Content placed on ``success``.
    public let onSuccess: Color

    /// Fill of a success banner or badge.
    public let successContainer: Color

    /// A situation that needs attention.
    public let warning: Color

    /// Content placed on ``warning``.
    public let onWarning: Color

    /// Fill of a warning banner or badge.
    public let warningContainer: Color

    /// Failures and destructive actions.
    public let error: Color

    /// Content placed on ``error``.
    public let onError: Color

    /// Fill of an error banner or badge.
    public let errorContainer: Color

    /// Neutral information.
    public let info: Color

    /// Content placed on ``info``.
    public let onInfo: Color

    /// Fill of an information banner or badge.
    public let infoContainer: Color

    // MARK: - Extended roles

    /// A solid primary fill while pressed.
    public let primaryPressed: Color

    /// Tinted fill for less prominent highlighted elements.
    public let secondaryContainer: Color

    /// Content placed on ``secondaryContainer``.
    public let onSecondaryContainer: Color

    /// Content placed on ``accent``.
    public let onAccent: Color

    /// A solid accent fill while pressed.
    public let accentPressed: Color

    /// Tinted fill for emphasized elements.
    public let accentContainer: Color

    /// Content placed on ``accentContainer``.
    public let onAccentContainer: Color

    /// Background of a screen with grouped content.
    public let backgroundGrouped: Color

    /// The strongest surface fill, nested inside other surfaces.
    public let surfaceTertiary: Color

    /// Hint text of an empty input.
    public let textPlaceholder: Color

    /// Text on a fill of the opposite scheme.
    public let textInverse: Color

    /// Main icons.
    public let iconPrimary: Color

    /// Supporting icons.
    public let iconSecondary: Color

    /// Least prominent icons.
    public let iconTertiary: Color

    /// Icons of a selected element.
    public let iconSelected: Color

    /// Icons of disabled controls.
    public let iconDisabled: Color

    /// Decorative edges that need less presence than ``border``.
    public let borderSubtle: Color

    /// Edge of the focused control.
    public let borderFocused: Color

    /// Fill of a disabled control.
    public let disabled: Color

    /// Content placed on ``disabled``.
    public let onDisabled: Color

    /// Fill of a selected row or item.
    public let selection: Color

    /// The veil behind modal content.
    public let overlay: Color

    /// The color of elevation shadows.
    public let shadow: Color

    /// Placeholder of content that is loading.
    public let skeleton: Color

    /// The moving highlight of ``skeleton``.
    public let skeletonHighlight: Color

    /// Creates a palette. Every parameter fills the property of the same name.
    ///
    /// - Parameters:
    ///   - primary: Prominent actions, selection and highlighted icons.
    ///   - onPrimary: Content placed on `primary`.
    ///   - primaryContainer: Tinted fill for selected or highlighted elements.
    ///   - onPrimaryContainer: Content placed on `primaryContainer`.
    ///   - secondary: Supporting brand color for less prominent actions.
    ///   - onSecondary: Content placed on `secondary`.
    ///   - accent: Emphasis outside of actions.
    ///   - background: Background of a screen.
    ///   - surface: Background of cards and inputs.
    ///   - surfaceVariant: Background of filled cards and image placeholders.
    ///   - surfaceElevated: Background of dialogs, popovers and sheets.
    ///   - textPrimary: Main text.
    ///   - textSecondary: Supporting text and field labels.
    ///   - textTertiary: Least prominent text.
    ///   - textDisabled: Text and icons of disabled controls.
    ///   - link: Tappable inline text.
    ///   - border: Edges of controls, such as inputs.
    ///   - separator: Dividers and the decorative edge of cards.
    ///   - gradientStart: First color of a brand gradient.
    ///   - gradientEnd: Last color of a brand gradient.
    ///   - success: A completed operation.
    ///   - onSuccess: Content placed on `success`.
    ///   - successContainer: Fill of a success banner or badge.
    ///   - warning: A situation that needs attention.
    ///   - onWarning: Content placed on `warning`.
    ///   - warningContainer: Fill of a warning banner or badge.
    ///   - error: Failures and destructive actions.
    ///   - onError: Content placed on `error`.
    ///   - errorContainer: Fill of an error banner or badge.
    ///   - info: Neutral information.
    ///   - onInfo: Content placed on `info`.
    ///   - infoContainer: Fill of an information banner or badge.
    ///   - primaryPressed: A solid primary fill while pressed. `nil` derives it.
    ///   - secondaryContainer: Tinted fill for less prominent highlighted elements. `nil` derives it.
    ///   - onSecondaryContainer: Content placed on `secondaryContainer`. `nil` derives it.
    ///   - onAccent: Content placed on `accent`. `nil` derives it.
    ///   - accentPressed: A solid accent fill while pressed. `nil` derives it.
    ///   - accentContainer: Tinted fill for emphasized elements. `nil` derives it.
    ///   - onAccentContainer: Content placed on `accentContainer`. `nil` derives it.
    ///   - backgroundGrouped: Background of a screen with grouped content. `nil` derives it.
    ///   - surfaceTertiary: The strongest surface fill, nested inside other surfaces. `nil` derives it.
    ///   - textPlaceholder: Hint text of an empty input. `nil` derives it.
    ///   - textInverse: Text on a fill of the opposite scheme. `nil` derives it.
    ///   - iconPrimary: Main icons. `nil` derives it.
    ///   - iconSecondary: Supporting icons. `nil` derives it.
    ///   - iconTertiary: Least prominent icons. `nil` derives it.
    ///   - iconSelected: Icons of a selected element. `nil` derives it.
    ///   - iconDisabled: Icons of disabled controls. `nil` derives it.
    ///   - borderSubtle: Decorative edges that need less presence than `border`. `nil` derives it.
    ///   - borderFocused: Edge of the focused control. `nil` derives it.
    ///   - disabled: Fill of a disabled control. `nil` derives it.
    ///   - onDisabled: Content placed on `disabled`. `nil` derives it.
    ///   - selection: Fill of a selected row or item. `nil` derives it.
    ///   - overlay: The veil behind modal content. `nil` derives it.
    ///   - shadow: The color of elevation shadows. `nil` derives it.
    ///   - skeleton: Placeholder of content that is loading. `nil` derives it.
    ///   - skeletonHighlight: The moving highlight of `skeleton`. `nil` derives it.
    public init(
        primary: Color,
        onPrimary: Color,
        primaryContainer: Color,
        onPrimaryContainer: Color,
        secondary: Color,
        onSecondary: Color,
        accent: Color,
        background: Color,
        surface: Color,
        surfaceVariant: Color,
        surfaceElevated: Color,
        textPrimary: Color,
        textSecondary: Color,
        textTertiary: Color,
        textDisabled: Color,
        link: Color,
        border: Color,
        separator: Color,
        gradientStart: Color,
        gradientEnd: Color,
        success: Color,
        onSuccess: Color,
        successContainer: Color,
        warning: Color,
        onWarning: Color,
        warningContainer: Color,
        error: Color,
        onError: Color,
        errorContainer: Color,
        info: Color,
        onInfo: Color,
        infoContainer: Color,
        primaryPressed: Color? = nil,
        secondaryContainer: Color? = nil,
        onSecondaryContainer: Color? = nil,
        onAccent: Color? = nil,
        accentPressed: Color? = nil,
        accentContainer: Color? = nil,
        onAccentContainer: Color? = nil,
        backgroundGrouped: Color? = nil,
        surfaceTertiary: Color? = nil,
        textPlaceholder: Color? = nil,
        textInverse: Color? = nil,
        iconPrimary: Color? = nil,
        iconSecondary: Color? = nil,
        iconTertiary: Color? = nil,
        iconSelected: Color? = nil,
        iconDisabled: Color? = nil,
        borderSubtle: Color? = nil,
        borderFocused: Color? = nil,
        disabled: Color? = nil,
        onDisabled: Color? = nil,
        selection: Color? = nil,
        overlay: Color? = nil,
        shadow: Color? = nil,
        skeleton: Color? = nil,
        skeletonHighlight: Color? = nil
    ) {
        self.primary = primary
        self.onPrimary = onPrimary
        self.primaryContainer = primaryContainer
        self.onPrimaryContainer = onPrimaryContainer
        self.secondary = secondary
        self.onSecondary = onSecondary
        self.accent = accent
        self.background = background
        self.surface = surface
        self.surfaceVariant = surfaceVariant
        self.surfaceElevated = surfaceElevated
        self.textPrimary = textPrimary
        self.textSecondary = textSecondary
        self.textTertiary = textTertiary
        self.textDisabled = textDisabled
        self.link = link
        self.border = border
        self.separator = separator
        self.gradientStart = gradientStart
        self.gradientEnd = gradientEnd
        self.success = success
        self.onSuccess = onSuccess
        self.successContainer = successContainer
        self.warning = warning
        self.onWarning = onWarning
        self.warningContainer = warningContainer
        self.error = error
        self.onError = onError
        self.errorContainer = errorContainer
        self.info = info
        self.onInfo = onInfo
        self.infoContainer = infoContainer
        self.primaryPressed = primaryPressed ?? primary
        self.secondaryContainer = secondaryContainer ?? primaryContainer
        self.onSecondaryContainer = onSecondaryContainer ?? onPrimaryContainer
        self.onAccent = onAccent ?? onPrimary
        self.accentPressed = accentPressed ?? accent
        self.accentContainer = accentContainer ?? primaryContainer
        self.onAccentContainer = onAccentContainer ?? onPrimaryContainer
        self.backgroundGrouped = backgroundGrouped ?? background
        self.surfaceTertiary = surfaceTertiary ?? surfaceVariant
        self.textPlaceholder = textPlaceholder ?? textTertiary
        self.textInverse = textInverse ?? background
        self.iconPrimary = iconPrimary ?? textPrimary
        self.iconSecondary = iconSecondary ?? textSecondary
        self.iconTertiary = iconTertiary ?? textTertiary
        self.iconSelected = iconSelected ?? primary
        self.iconDisabled = iconDisabled ?? textDisabled
        self.borderSubtle = borderSubtle ?? separator
        self.borderFocused = borderFocused ?? primary
        self.disabled = disabled ?? separator
        self.onDisabled = onDisabled ?? textDisabled
        self.selection = selection ?? primaryContainer
        self.overlay = overlay ?? Color.black.opacity(DSOpacity.mediaScrim)
        self.shadow = shadow ?? Color.black.opacity(DSOpacity.primaryGlowLight)
        self.skeleton = skeleton ?? surfaceVariant
        self.skeletonHighlight = skeletonHighlight ?? surface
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
