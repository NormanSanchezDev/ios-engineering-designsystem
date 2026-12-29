//
//  DSButtonProvider.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// A button to sign in with Apple, Google, Facebook or LinkedIn.
///
/// ## Overview
///
/// Each button follows the branding guidelines of its provider: official colors, logo,
/// call-to-action text and padding. Because those guidelines forbid changing the button,
/// the colors, logo and corner radius do not come from ``DSTheme`` and the button does not use
/// Liquid Glass.
///
/// ```swift
/// DSButtonProvider(
///     model: DSButtonProviderModel(provider: .google, label: .continueWith),
///     action: signInWithGoogle
/// )
/// ```
///
/// | Provider | Look | Phrases |
/// |---|---|---|
/// | Apple | Black, white or white with outline; Apple logo from SF Symbols | Sign in, sign up, continue |
/// | Google | Light, neutral or dark; the color "G"; 40 pt height; 16, 12 and 16 pt padding | Sign in, sign up, continue |
/// | Facebook | `#1877F2` with the white logo | Login, continue |
/// | LinkedIn | `#0A66C2` with the white [in] logo | Sign in, sign up, continue |
///
/// Place the buttons of different providers together with the same width. Google asks that its
/// button is at least as prominent as the other sign-in options.
///
/// The button only reports the tap. Your app runs the provider's SDK or authorization flow. For
/// Apple you can also use the system `SignInWithAppleButton`, which this button mirrors.
///
/// ## Localization
///
/// The phrases are localized by the package, in English and Spanish. Other languages fall back to
/// English until you add them.
///
/// ## Accessibility
///
/// The phrase is the accessibility label and the logo is hidden from VoiceOver. The text follows
/// Dynamic Type and wraps, and the tappable area is at least the platform's comfortable target.
/// Text and surface keep at least 4.5:1 contrast in the official colors. The official Facebook
/// blue gives white text 4.2:1, so its label is bold, which counts as large text (3:1).
///
/// ## Platforms
///
/// Available on iOS and macOS. The font is the system font, because Google Sans is not
/// distributed with the package.
public struct DSButtonProvider: View {

    @Environment(\.colorScheme) private var colorScheme

    private let model: DSButtonProviderModel
    private let action: () -> Void

    /// Creates a provider button.
    ///
    /// - Parameters:
    ///   - model: The provider, phrase, color mode and shape.
    ///   - action: Performed when the person activates the button.
    public init(model: DSButtonProviderModel, action: @escaping () -> Void) {
        self.model = model
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: DSProviderBrand.logoSpacing) {
                DSProviderBrand.logo(for: model.provider)
                Text(model.title)
                    .font(DSProviderBrand.font(for: model.provider))
                    .multilineTextAlignment(.center)
            }
        }
        .buttonStyle(
            DSButtonProviderStyle(
                palette: DSProviderBrand.palette(
                    provider: model.provider,
                    style: model.style,
                    scheme: colorScheme
                ),
                shape: model.shape
            )
        )
    }
}

#if DEBUG

#Preview("DSButtonProvider · Interactive") {
    @Previewable @State var lastTapped = "Nothing yet"
    @Previewable @State var isDisabled = false
    DSPreviewCanvas {
        Text(verbatim: "Last tapped: \(lastTapped)")
        Toggle("Disabled", isOn: $isDisabled)
        ForEach([DSProvider.apple, .google, .facebook, .linkedin], id: \.self) { provider in
            DSButtonProvider(model: DSButtonProviderModel(provider: provider)) {
                lastTapped = "\(provider)"
            }
        }
        .disabled(isDisabled)
    }
}

#Preview("DSButtonProvider · Styles and shapes") {
    DSPreviewCanvas {
        ForEach([DSProviderStyle.light, .neutral, .dark], id: \.self) { style in
            DSButtonProvider(
                model: DSButtonProviderModel(provider: .apple, style: style),
                action: {}
            )
            DSButtonProvider(
                model: DSButtonProviderModel(provider: .google, style: style),
                action: {}
            )
            DSButtonProvider(
                model: DSButtonProviderModel(
                    provider: .google,
                    style: style,
                    shape: .pill
                ),
                action: {}
            )
        }
    }
}

#Preview("DSButtonProvider · Labels") {
    DSPreviewCanvas {
        ForEach([DSProvider.apple, .google, .facebook, .linkedin], id: \.self) { provider in
            DSButtonProvider(
                model: DSButtonProviderModel(provider: provider, label: .signUp),
                action: {}
            )
            DSButtonProvider(
                model: DSButtonProviderModel(provider: provider, label: .continueWith),
                action: {}
            )
        }
    }
}

#Preview("DSButtonProvider · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSButtonProvider(model: DSButtonProviderModel(provider: .apple), action: {})
        DSButtonProvider(model: DSButtonProviderModel(provider: .google), action: {})
        DSButtonProvider(model: DSButtonProviderModel(provider: .facebook), action: {})
        DSButtonProvider(model: DSButtonProviderModel(provider: .linkedin), action: {})
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#Preview("DSButtonProvider · Right to left") {
    DSPreviewCanvas {
        DSButtonProvider(model: DSButtonProviderModel(provider: .google), action: {})
        DSButtonProvider(model: DSButtonProviderModel(provider: .facebook), action: {})
    }
    .environment(\.layoutDirection, .rightToLeft)
}

#endif
