//
//  DSButtonProviderTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI
import Testing
@testable import ios_engineering_designsystem

@Suite("Provider button")
struct DSButtonProviderTests {

    @Test(
        "Given a provider and a label, when reading the title in English, then it is an allowed phrase",
        arguments: [
            (DSProvider.apple, DSProviderLabel.signIn, "Sign in with Apple"),
            (.google, .signUp, "Sign up with Google"),
            (.google, .continueWith, "Continue with Google"),
            (.facebook, .signIn, "Login with Facebook"),
            (.facebook, .signUp, "Continue with Facebook"),
            (.linkedin, .continueWith, "Continue with LinkedIn")
        ]
    )
    func englishTitle(provider: DSProvider, label: DSProviderLabel, expected: String) {
        let model = DSButtonProviderModel(provider: provider, label: label)

        #expect(title(of: model, language: "en") == expected)
    }

    @Test("Given a Google button, when reading the title in Spanish, then it is translated")
    func spanishTitle() {
        let model = DSButtonProviderModel(provider: .google)

        #expect(title(of: model, language: "es") == "Iniciar sesión con Google")
    }

    @Test(
        "Given the Google styles, when resolving the palette, then it matches the branding guidelines",
        arguments: [
            (DSProviderStyle.light, 0xFFFFFF, 0x1F1F1F),
            (.neutral, 0xF2F2F2, 0x1F1F1F),
            (.dark, 0x131314, 0xE3E3E3)
        ]
    )
    func googlePalette(style: DSProviderStyle, fill: Int, content: Int) {
        let palette = DSProviderBrand.palette(provider: .google, style: style, scheme: .light)

        #expect(hex(palette.fill) == fill)
        #expect(hex(palette.content) == content)
        #expect((palette.stroke != nil) == (style != .neutral))
    }

    @Test("Given the blue providers, when resolving the palette, then the style is ignored")
    func blueProviders() {
        for style in [DSProviderStyle.light, .neutral, .dark, .automatic] {
            let facebook = DSProviderBrand.palette(provider: .facebook, style: style, scheme: .dark)
            let linkedin = DSProviderBrand.palette(provider: .linkedin, style: style, scheme: .dark)

            #expect(hex(facebook.fill) == 0x1877F2)
            #expect(hex(linkedin.fill) == 0x0A66C2)
            #expect(hex(facebook.content) == 0xFFFFFF)
        }
    }

    @Test("Given automatic style, when the appearance changes, then the button follows it")
    func automaticStyle() {
        let light = DSProviderBrand.palette(provider: .google, style: .automatic, scheme: .light)
        let dark = DSProviderBrand.palette(provider: .google, style: .automatic, scheme: .dark)

        #expect(hex(light.fill) == 0xFFFFFF)
        #expect(hex(dark.fill) == 0x131314)
    }

    @Test(
        "Given every provider style, when comparing text and fill, then contrast meets its text size",
        arguments: [DSProvider.apple, .google, .facebook, .linkedin]
    )
    func contrast(provider: DSProvider) {
        let environment = EnvironmentValues()

        for style in [DSProviderStyle.light, .neutral, .dark] {
            let palette = DSProviderBrand.palette(provider: provider, style: style, scheme: .light)
            let text = luminance(palette.content.resolve(in: environment))
            let fill = luminance(palette.fill.resolve(in: environment))
            let ratio = (max(text, fill) + 0.05) / (min(text, fill) + 0.05)

            let minimum: Float = provider == .facebook ? 3 : 4.5

            #expect(ratio >= minimum, "\(provider) \(style): \(ratio)")
        }
    }

    private func title(of model: DSButtonProviderModel, language: String) -> String {
        var resource = model.title
        resource.locale = Locale(identifier: language)
        return String(localized: resource)
    }

    private func hex(_ color: Color) -> Int {
        let resolved = color.resolve(in: EnvironmentValues())
        let red = Int((resolved.red * 255).rounded())
        let green = Int((resolved.green * 255).rounded())
        let blue = Int((resolved.blue * 255).rounded())
        return (red << 16) | (green << 8) | blue
    }

    private func luminance(_ color: Color.Resolved) -> Float {
        0.2126 * color.linearRed + 0.7152 * color.linearGreen + 0.0722 * color.linearBlue
    }
}
