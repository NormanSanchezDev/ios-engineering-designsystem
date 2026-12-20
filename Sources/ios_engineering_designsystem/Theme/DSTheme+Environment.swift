//
//  DSTheme+Environment.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

public extension EnvironmentValues {

    /// The theme inherited by Design System components.
    @Entry var dsTheme: DSTheme = DSTheme()
}

public extension View {
    /// Applies a theme to the view hierarchy.
    func dsTheme(_ theme: DSTheme) -> some View {
        environment(\.dsTheme, theme)
    }
}
