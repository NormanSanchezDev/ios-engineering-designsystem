<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/banner-dark.svg">
  <img src=".github/assets/banner-light.svg" alt="iOS Engineering Design System" width="100%">
</picture>

<p>
  <a href="CHANGELOG.md"><img src="https://img.shields.io/badge/version-0.2.1-7D2AE8?style=flat-square" alt="Version 0.2.1"></a>
  <img src="https://img.shields.io/badge/Swift-6.4-7D2AE8?style=flat-square" alt="Swift 6.4">
  <img src="https://img.shields.io/badge/platforms-iOS_27_%7C_macOS_27-7D2AE8?style=flat-square" alt="iOS 27 and macOS 27">
  <img src="https://img.shields.io/badge/SPM-compatible-7D2AE8?style=flat-square" alt="Swift Package Manager">
  <a href="LICENCE"><img src="https://img.shields.io/badge/license-MIT-7D2AE8?style=flat-square" alt="MIT license"></a>
</p>

A SwiftUI Design System distributed as a Swift package. Components read their colors and typography from a theme, so each app keeps its own identity while sharing layout, behavior and accessibility.

- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [Components](#components)
- [Localization](#localization)
- [Documentation](#documentation)
- [Theming](#theming)
- [Tokens](#tokens)
- [Development](#development)
- [Known limitations](#known-limitations)

## Requirements

| | Minimum |
|---|---|
| Swift tools | 6.4 |
| iOS | 27 |
| macOS | 27 |

## Installation

The repository is private. Add your GitHub account in **Xcode › Settings › Accounts** first.

### Xcode

1. Choose **File › Add Package Dependencies**.
2. Enter `https://github.com/NormanSanchezDev/ios-engineering-designsystem`.
3. Select **Up to Next Minor Version**, starting at `0.2.1`.
4. Add the `ios-engineering-designsystem` library to your target.

### Package.swift

```swift
dependencies: [
    .package(
        url: "https://github.com/NormanSanchezDev/ios-engineering-designsystem.git",
        .upToNextMinor(from: "0.2.1")
    )
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(
                name: "ios-engineering-designsystem",
                package: "ios-engineering-designsystem"
            )
        ]
    )
]
```

## Usage

```swift
import SwiftUI
import ios_engineering_designsystem

struct SignInView: View {

    @State private var email = ""

    var body: some View {
        DSCard(model: DSCardModel(title: "Welcome", subtitle: "Sign in to continue")) {
            DSField(
                model: DSFieldModel(title: "Email", prompt: "name@example.com", type: .email),
                text: $email
            )
            DSButton(model: DSButtonModel(title: "Continue")) {
                signIn()
            }
        }
        .padding(DSSpacing.spacing16)
    }

    private func signIn() {}
}
```

## Components

| Component | Purpose | Variants |
|---|---|---|
| `DSButton` | An action, with optional symbol and loading state. | `primary`, `secondary`, `tertiary`, `destructive`, `floating` |
| `DSCarousel` | Horizontal or vertical scrolling strip for any content. | `intrinsic`, `prominent`, `page` items |
| `DSCard` | A surface for related content. Optional tap action, icons and background image. | `outlined`, `filled` |
| `DSIconButton` | A round symbol-only action with a required VoiceOver label. | Same as `DSButton` |
| `DSButtonProvider` | Sign in with Apple, Google, Facebook or LinkedIn, with each brand's colors, logo and phrase. Not themed and without Liquid Glass, as the brands require. | `signIn`, `signUp`, `continueWith` labels; `automatic`, `light`, `neutral`, `dark` styles; `rectangular`, `pill` shapes |
| `DSField` | A labeled input with an error message. | `text`, `email`, `password`, `dateOfBirth`, `phone` |
| `DSLabel` | A status message with a symbol, with or without a tinted background. | `error`, `success`, `warning`, `info` |
| `DSImage` | A remote image with loading and failure states. | `banner`, `thumbnail`, `avatar` |
| `DSText` | Text with a semantic style from the theme. Renders `<b>`, `<i>`, `<a href>` and `<br>` too, with links in the theme link color and never underlined. | `title`, `title2`, `title3`, `body`, `caption`, `footnote`, `overline` |
| `DSBackground` | A flat screen background with a faint dot grid from the theme. | |
| `DSImageBackground` | A full screen remote image behind your content, with an adjustable black fade for legibility. | `scrimOpacity`, `scrimEdge` (`top`, `bottom`, `all`) |
| `DSVideoBackground` | A full screen muted looping video behind your content, darkened by an adjustable black layer. Reads a file from your bundle, a Design System video or a URL, or crossfades through several Design System videos. | `source`, `scrimOpacity`, `scrimEdge`, `loops` |
| `DSLottie` | A Lottie animation from a bundle or URL. Respects Reduce Motion. | |
| `DSVideo` | A video player with system controls, autoplay, loop and mute. | |
| `showDSSheet` | A sheet with title, close button and scrollable content. | |
| `showDSDialog` | A themed modal dialog with one or two actions. | |
| `dsAlert` | A themed alert with a title, an optional description and a button that closes it. | `DSAlertModel` |

`DSButtonStyle` applies the button look to a native `Button`.

`DSButton` hugs its title. Use `.buttonSizing(.flexible)` to fill the available width, then add the margin with `.padding(DSSpacing.spacing16)`.

## Localization

Every text a component receives is a `LocalizedStringResource`, which carries the bundle it belongs to. Translations of your texts live in your app. The only strings the package ships are the phrases of `DSButtonProvider`, in English and Spanish.

A literal is looked up in the main bundle, so your app's `Localizable` works with no extra code:

```swift
DSButtonModel(title: "Continue")
```

From a framework or a package module, pass that module's bundle:

```swift
DSButtonModel(title: LocalizedStringResource("Continue", bundle: #bundle))
```

## Documentation

Every public symbol has a DocC page, and the landing page groups them by purpose: text, buttons, containers, input and media, sheets and dialogs, foundations and theme.

From an app that depends on this package, in Xcode:

1. Choose **Product ▸ Build Documentation** (⌃⇧⌘D) once, so Xcode builds the package pages.
2. Open **Help ▸ Developer Documentation** and look for `ios_engineering_designsystem` in the sidebar.

Without building, option-click any symbol in your code to read its summary in Quick Help.

## Theming

Define your palette once and apply it at the root of the app. Every component below picks it up.

```swift
extension DSColors {

    static let brand = DSColors(
        primary: Color("BrandPrimary"),
        onPrimary: Color("BrandOnPrimary"),
        primaryContainer: Color("BrandPrimaryContainer"),
        onPrimaryContainer: Color("BrandOnPrimaryContainer"),
        secondary: Color("BrandSecondary"),
        onSecondary: Color("BrandOnSecondary"),
        accent: Color("BrandAccent"),
        background: Color("BrandBackground"),
        surface: Color("BrandSurface"),
        surfaceVariant: Color("BrandSurfaceVariant"),
        surfaceElevated: Color("BrandSurfaceElevated"),
        textPrimary: Color("BrandTextPrimary"),
        textSecondary: Color("BrandTextSecondary"),
        textTertiary: Color("BrandTextTertiary"),
        textDisabled: Color("BrandTextDisabled"),
        link: Color("BrandLink"),
        border: Color("BrandBorder"),
        separator: Color("BrandSeparator"),
        gradientStart: Color("BrandGradientStart"),
        gradientEnd: Color("BrandGradientEnd"),
        success: Color("BrandSuccess"),
        onSuccess: Color("BrandOnSuccess"),
        successContainer: Color("BrandSuccessContainer"),
        warning: Color("BrandWarning"),
        onWarning: Color("BrandOnWarning"),
        warningContainer: Color("BrandWarningContainer"),
        error: Color("BrandError"),
        onError: Color("BrandOnError"),
        errorContainer: Color("BrandErrorContainer"),
        info: Color("BrandInfo"),
        onInfo: Color("BrandOnInfo"),
        infoContainer: Color("BrandInfoContainer")
    )
}
```

```swift
ContentView()
    .dsTheme(DSTheme(colors: .brand))
```

The extended roles of `DSColors` are optional; the rest are required. Without a theme, components use `DSColors.standard`, which is built around the forest, sand and amber brand colors and supports Light and Dark.

| Role | Colors | Use |
|---|---|---|
| Brand | `primary`, `primaryContainer`, `secondary`, `accent` | Actions, selection and emphasis |
| Content on brand | `onPrimary`, `onPrimaryContainer`, `onSecondary` | Text and icons over the matching brand color |
| Surfaces | `background`, `surface`, `surfaceVariant`, `surfaceElevated` | Screen, cards and inputs, filled cards, and floating content such as dialogs |
| Text | `textPrimary`, `textSecondary`, `textTertiary`, `textDisabled`, `link` | Label hierarchy, disabled controls and tappable text |
| Lines | `border`, `separator` | Edges of controls (3:1) and decorative dividers |
| Status | `success`, `warning`, `error`, `info`, each with `on…` and `…Container` | Feedback, banners and badges |

Text over its matching color keeps a contrast ratio of at least 4.5:1 in Light and Dark; the unit tests enforce it. Do not convey a state with color alone: add a symbol or a label. Typography is replaced the same way, through `DSTheme(typography:)`.

To use your brand font, describe the family with `DSFont`. Your app adds and registers the font files; the names are PostScript names. A name that is not registered falls back to the system font.

```swift
extension DSFont {

    static let brand = DSFont(
        regular: "Inter-Regular",
        semibold: "Inter-SemiBold",
        bold: "Inter-Bold"
    )
}
```

```swift
ContentView()
    .dsTheme(DSTheme(colors: .brand, typography: DSTypography(font: .brand)))
```

For one style only, pass it to `DSTypography(body:)` and the other parameters of that initializer.

## Tokens

Use these for layout, so your screens line up with the components.

| Type | Values |
|---|---|
| `DSSpacing` | `spacing1`, `spacing4`, `spacing8`, `spacing12`, `spacing16`, `spacing24`, `spacing32`, `spacing48`, `spacing80`, `spacing100` |
| `DSRadius` | `radius12` |
| `DSHeight` | `avatar`, `thumbnail`, `carousel`, `minimumTarget` |
| `DSWidth` | `popover`, `dialog`, `sheet` |
| `DSOpacity` | `scrim`, `mediaScrim`, `darkness`, `tintedSurface`, `pressed`, `disabled`, and the `ambient` and `Glow` values of `DSBackground` |
| `DSAnimation` | `press`, `standard`, `ambient`, `pressedScale`, `pressedSurfaceScale` |
| `DSShapes` | `borderWidth`, `squareRatio`, `bannerRatio` |
| `DSFontSize` | `title`, `title2`, `title3`, `headline`, `body`, `subheadline`, `footnote`, `caption`, `caption2` |

## Development

```bash
git clone https://github.com/NormanSanchezDev/ios-engineering-designsystem.git
cd ios-engineering-designsystem
open Package.swift
```

Run the test plan:

```bash
xcodebuild test \
  -scheme ios-engineering-designsystem \
  -testPlan ios-engineering-designsystem \
  -destination platform=macOS
```

Components and foundations include Xcode previews; use Live mode to try actions, states and motion. API documentation is built with **Product › Build Documentation**.

The conventions used here come from [ios-engineering-skill](https://github.com/NormanSanchezDev/ios-engineering-skill).

Branches and versioning are described in [CONTRIBUTING.md](CONTRIBUTING.md).

## Known limitations

- The API may change before 1.0.
- watchOS and visionOS are not supported yet. watchOS does not build because of the `LoremIpsum-Swift` dependency.
- Liquid Glass, motion and VoiceOver have not been reviewed on a device.

## License

[MIT](LICENCE) © 2026 Norman Sánchez
