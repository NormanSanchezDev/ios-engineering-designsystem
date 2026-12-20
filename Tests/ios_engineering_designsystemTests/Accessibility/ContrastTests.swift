//
//  ContrastTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI
import Testing
@testable import ios_engineering_designsystem

@Suite("Color contrast")
struct ContrastTests {

    @Test(
        "Given the default theme, when resolving component text colors, then contrast is at least 4.5",
        arguments: [ColorScheme.light, .dark]
    )
    func textContrast(scheme: ColorScheme) {
        var environment = EnvironmentValues()
        environment.colorScheme = scheme
        let colors = DSTheme().colors
        let pairs: [(String, Color, Color)] = [
            ("textPrimary on surface", colors.textPrimary, colors.surface),
            ("textSecondary on surface", colors.textSecondary, colors.surface),
            ("textPrimary on surfaceVariant", colors.textPrimary, colors.surfaceVariant),
            ("onPrimary on primary", colors.onPrimary, colors.primary),
            ("onPrimary on error", colors.onPrimary, colors.error),
            ("error on surface", colors.error, colors.surface)
        ]

        for (name, foreground, background) in pairs {
            let first = luminance(foreground.resolve(in: environment))
            let second = luminance(background.resolve(in: environment))
            let ratio = (max(first, second) + 0.05) / (min(first, second) + 0.05)

            #expect(ratio >= 4.5, "\(name): \(ratio)")
        }
    }

    @Test(
        "Given a card over any image, when reading its secondary text, then contrast is at least 4.5",
        arguments: [ColorScheme.light, .dark]
    )
    func scrimContrast(scheme: ColorScheme) {
        var environment = EnvironmentValues()
        environment.colorScheme = scheme
        let colors = DSTheme().colors
        let text = luminance(colors.textSecondary.resolve(in: environment))
        let surface = colors.surface.resolve(in: environment)
        let opacity = Float(DSOpacity.scrim)

        for image in [Float(0), 1] {
            let blended = Color.Resolved(
                red: surface.red * opacity + image * (1 - opacity),
                green: surface.green * opacity + image * (1 - opacity),
                blue: surface.blue * opacity + image * (1 - opacity)
            )
            let background = luminance(blended)
            let ratio = (max(text, background) + 0.05) / (min(text, background) + 0.05)

            #expect(ratio >= 4.5, "image \(image): \(ratio)")
        }
    }

    private func luminance(_ color: Color.Resolved) -> Float {
        0.2126 * color.linearRed + 0.7152 * color.linearGreen + 0.0722 * color.linearBlue
    }
}
