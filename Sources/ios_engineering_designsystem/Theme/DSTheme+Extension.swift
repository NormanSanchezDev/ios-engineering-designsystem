//
//  DSTheme+Extension.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

import SwiftUI

public extension DSColors {

    /// The default asset-backed colors.
    static let standard = DSColors(
        primary: Color("primary", bundle: .module),
        onPrimary: Color("on-primary", bundle: .module),
        secondary: Color("secondary", bundle: .module),
        accent: Color("accent", bundle: .module),
        background: Color("background", bundle: .module),
        surface: Color("surface", bundle: .module),
        surfaceVariant: Color("surface-variant", bundle: .module),
        textPrimary: Color("text-primary", bundle: .module),
        textSecondary: Color("text-secondary", bundle: .module),
        textTertiary: Color("text-tertiary", bundle: .module),
        border: Color("border", bundle: .module),
        gradientStart: Color("gradient-start", bundle: .module),
        gradientEnd: Color("gradient-end", bundle: .module),
        success: Color("success", bundle: .module),
        warning: Color("warning", bundle: .module),
        error: Color("error", bundle: .module)
    )
}
