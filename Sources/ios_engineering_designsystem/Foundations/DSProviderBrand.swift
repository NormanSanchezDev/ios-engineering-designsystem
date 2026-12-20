//
//  DSProviderBrand.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// The fixed metrics, colors, font and logos that identity providers require for their buttons.
///
/// These values come from each provider's branding guidelines. They are not part of the theme,
/// because the guidelines forbid changing them.
enum DSProviderBrand {

    struct Palette {
        let fill: Color
        let stroke: Color?
        let content: Color
    }

    static let height: CGFloat = 40

    static let minimumWidth: CGFloat = 140

    static let cornerRadius: CGFloat = 4

    static let logoSide: CGFloat = 20

    static let horizontalPadding: CGFloat = 16

    static let logoSpacing: CGFloat = 12

    static let strokeWidth: CGFloat = 1

    static let font: Font = .subheadline.weight(.medium)

    static let boldFont: Font = .subheadline.weight(.bold)

    static func font(for provider: DSProvider) -> Font {
        provider == .facebook ? boldFont : font
    }

    private static let black = color(0x000000)

    private static let white = color(0xFFFFFF)

    static func palette(
        provider: DSProvider,
        style: DSProviderStyle,
        scheme: ColorScheme
    ) -> Palette {
        switch provider {
        case .apple:
            applePalette(style: resolved(style, scheme: scheme))
        case .google:
            googlePalette(style: resolved(style, scheme: scheme))
        case .facebook:
            Palette(
                fill: color(0x1877F2),
                stroke: nil,
                content: white
            )
        case .linkedin:
            Palette(
                fill: color(0x0A66C2),
                stroke: nil,
                content: white
            )
        }
    }

    @ViewBuilder
    static func logo(for provider: DSProvider) -> some View {
        switch provider {
        case .apple:
            mark(Image(systemName: "apple.logo"))
        case .google:
            mark(Image(decorative: "provider-google", bundle: .module))
        case .facebook:
            mark(Image(decorative: "provider-facebook", bundle: .module))
        case .linkedin:
            mark(Image(decorative: "provider-linkedin", bundle: .module))
        }
    }

    private static func mark(_ image: Image) -> some View {
        image
            .resizable()
            .scaledToFit()
            .frame(
                width: logoSide,
                height: logoSide
            )
            .accessibilityHidden(true)
    }

    private static func resolved(_ style: DSProviderStyle, scheme: ColorScheme) -> DSProviderStyle {
        guard style == .automatic else {
            return style
        }
        return scheme == .dark ? .dark : .light
    }

    private static func applePalette(style: DSProviderStyle) -> Palette {
        switch style {
        case .dark:
            Palette(
                fill: black,
                stroke: nil,
                content: white
            )
        case .neutral:
            Palette(
                fill: white,
                stroke: nil,
                content: black
            )
        case .light, .automatic:
            Palette(
                fill: white,
                stroke: black,
                content: black
            )
        }
    }

    private static func googlePalette(style: DSProviderStyle) -> Palette {
        switch style {
        case .dark:
            Palette(
                fill: color(0x131314),
                stroke: color(0x8E918F),
                content: color(0xE3E3E3)
            )
        case .neutral:
            Palette(
                fill: color(0xF2F2F2),
                stroke: nil,
                content: color(0x1F1F1F)
            )
        case .light, .automatic:
            Palette(
                fill: white,
                stroke: color(0x747775),
                content: color(0x1F1F1F)
            )
        }
    }

    private static func color(_ hex: UInt32) -> Color {
        Color(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
