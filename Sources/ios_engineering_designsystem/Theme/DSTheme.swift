//
//  DSTheme.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Defines the visual configuration of the design system.
public struct DSTheme: Sendable {

    /// The semantic colors.
    public let colors: DSColors

    /// The semantic typography.
    public let typography: DSTypography

    /// Creates a theme.
    ///
    /// - Parameters:
    ///   - colors: The semantic colors.
    ///   - typography: The semantic typography.
    public init(colors: DSColors = .standard, typography: DSTypography = DSTypography()) {
        self.colors = colors
        self.typography = typography
    }
}
