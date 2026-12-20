//
//  DSTheme+Extension.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

public extension DSColors {

    /// The default asset-backed colors, built around the brand color `#7D2AE8`.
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
        infoContainer: Color("info-container", bundle: .module)
    )
}
