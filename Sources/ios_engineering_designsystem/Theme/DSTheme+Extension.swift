//
//  DSTheme+Extension.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

public extension DSColors {

    /// The default asset-backed colors, built around the forest, sand and amber brand colors.
    static let standard = DSColors(
        primary: Color("primary", bundle: .module),
        onPrimary: Color("on-primary", bundle: .module),
        primaryContainer: Color("primary-container", bundle: .module),
        onPrimaryContainer: Color("on-primary-container", bundle: .module),
        secondary: Color("secondary", bundle: .module),
        onSecondary: Color("on-secondary", bundle: .module),
        accent: Color("accent", bundle: .module),
        background: Color("background", bundle: .module),
        surface: Color("surface", bundle: .module),
        surfaceVariant: Color("surface-variant", bundle: .module),
        surfaceElevated: Color("surface-elevated", bundle: .module),
        textPrimary: Color("text-primary", bundle: .module),
        textSecondary: Color("text-secondary", bundle: .module),
        textTertiary: Color("text-tertiary", bundle: .module),
        textDisabled: Color("text-disabled", bundle: .module),
        link: Color("link", bundle: .module),
        border: Color("border", bundle: .module),
        separator: Color("separator", bundle: .module),
        gradientStart: Color("gradient-start", bundle: .module),
        gradientEnd: Color("gradient-end", bundle: .module),
        success: Color("success", bundle: .module),
        onSuccess: Color("on-success", bundle: .module),
        successContainer: Color("success-container", bundle: .module),
        warning: Color("warning", bundle: .module),
        onWarning: Color("on-warning", bundle: .module),
        warningContainer: Color("warning-container", bundle: .module),
        error: Color("error", bundle: .module),
        onError: Color("on-error", bundle: .module),
        errorContainer: Color("error-container", bundle: .module),
        info: Color("info", bundle: .module),
        onInfo: Color("on-info", bundle: .module),
        infoContainer: Color("info-container", bundle: .module),
        primaryPressed: Color("primary-pressed", bundle: .module),
        secondaryContainer: Color("secondary-container", bundle: .module),
        onSecondaryContainer: Color("on-secondary-container", bundle: .module),
        onAccent: Color("on-accent", bundle: .module),
        accentPressed: Color("accent-pressed", bundle: .module),
        accentContainer: Color("accent-container", bundle: .module),
        onAccentContainer: Color("on-accent-container", bundle: .module),
        backgroundGrouped: Color("background-grouped", bundle: .module),
        surfaceTertiary: Color("surface-tertiary", bundle: .module),
        textPlaceholder: Color("text-placeholder", bundle: .module),
        textInverse: Color("text-inverse", bundle: .module),
        iconPrimary: Color("icon-primary", bundle: .module),
        iconSecondary: Color("icon-secondary", bundle: .module),
        iconTertiary: Color("icon-tertiary", bundle: .module),
        iconSelected: Color("icon-selected", bundle: .module),
        iconDisabled: Color("icon-disabled", bundle: .module),
        borderSubtle: Color("border-subtle", bundle: .module),
        borderFocused: Color("border-focused", bundle: .module),
        disabled: Color("disabled", bundle: .module),
        onDisabled: Color("on-disabled", bundle: .module),
        selection: Color("selection", bundle: .module),
        overlay: Color("overlay", bundle: .module),
        shadow: Color("shadow", bundle: .module),
        skeleton: Color("skeleton", bundle: .module),
        skeletonHighlight: Color("skeleton-highlight", bundle: .module)
    )
}
