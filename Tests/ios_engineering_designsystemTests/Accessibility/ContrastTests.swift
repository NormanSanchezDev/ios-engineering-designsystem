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
        let surfaces: [(String, Color)] = [
            ("background", colors.background),
            ("surface", colors.surface),
            ("surfaceVariant", colors.surfaceVariant),
            ("surfaceElevated", colors.surfaceElevated)
        ]
        let content: [(String, Color)] = [
            ("textPrimary", colors.textPrimary),
            ("textSecondary", colors.textSecondary),
            ("textTertiary", colors.textTertiary)
        ]
        var pairs: [(String, Color, Color)] = [
            ("link on background", colors.link, colors.background),
            ("link on surface", colors.link, colors.surface),
            ("primary on surface", colors.primary, colors.surface),
            ("onPrimary on primary", colors.onPrimary, colors.primary),
            ("onPrimaryContainer on primaryContainer", colors.onPrimaryContainer, colors.primaryContainer),
            ("onSecondary on secondary", colors.onSecondary, colors.secondary),
            ("secondary on surface", colors.secondary, colors.surface),
            ("onAccent on accent", colors.onAccent, colors.accent),
            ("onAccentContainer on accentContainer", colors.onAccentContainer, colors.accentContainer),
            ("onSecondaryContainer on secondaryContainer", colors.onSecondaryContainer, colors.secondaryContainer),
            ("onSuccess on success", colors.onSuccess, colors.success),
            ("success on successContainer", colors.success, colors.successContainer),
            ("success on surface", colors.success, colors.surface),
            ("onWarning on warning", colors.onWarning, colors.warning),
            ("warning on warningContainer", colors.warning, colors.warningContainer),
            ("warning on surface", colors.warning, colors.surface),
            ("onError on error", colors.onError, colors.error),
            ("error on errorContainer", colors.error, colors.errorContainer),
            ("error on surface", colors.error, colors.surface),
            ("onInfo on info", colors.onInfo, colors.info),
            ("info on infoContainer", colors.info, colors.infoContainer),
            ("info on surface", colors.info, colors.surface)
        ]
        for (surfaceName, surface) in surfaces {
            for (contentName, text) in content {
                pairs.append(("\(contentName) on \(surfaceName)", text, surface))
            }
        }

        for (name, foreground, background) in pairs {
            let ratio = contrastRatio(foreground, background, in: environment)

            #expect(ratio >= 4.5, "\(name): \(ratio)")
        }
    }

    @Test(
        "Given the default theme, when resolving control edges, then contrast against surface is at least 3",
        arguments: [ColorScheme.light, .dark]
    )
    func borderContrast(scheme: ColorScheme) {
        var environment = EnvironmentValues()
        environment.colorScheme = scheme
        let colors = DSTheme().colors

        let ratio = contrastRatio(colors.border, colors.surface, in: environment)

        #expect(ratio >= 3, "border on surface: \(ratio)")
    }

    @Test("Given the default theme in Light, when resolving primary, then it is the brand forest 20261E")
    func brandPrimary() {
        var environment = EnvironmentValues()
        environment.colorScheme = .light

        let resolved = DSTheme().colors.primary.resolve(in: environment)

        #expect(abs(resolved.red * 255 - 0x20) < 1.5)
        #expect(abs(resolved.green * 255 - 0x26) < 1.5)
        #expect(abs(resolved.blue * 255 - 0x1E) < 1.5)
    }

    private func contrastRatio(_ first: Color, _ second: Color, in environment: EnvironmentValues) -> Float {
        let firstLuminance = luminance(first.resolve(in: environment))
        let secondLuminance = luminance(second.resolve(in: environment))
        return (max(firstLuminance, secondLuminance) + 0.05) / (min(firstLuminance, secondLuminance) + 0.05)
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
