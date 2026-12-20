# ``ios_engineering_designsystem``

Reusable SwiftUI components with semantic tokens and an injectable theme.

## Overview

Components read colors and typography from ``DSTheme``. Apply a custom theme to a view
hierarchy with the `dsTheme(_:)` modifier.

```swift
ContentView()
    .dsTheme(DSTheme(typography: DSTypography(title: .title2)))
```

## Localization

Every text a component receives is a `LocalizedStringResource`, which carries the bundle it belongs to. The package ships no strings of its own: translations live in your app.

A literal is looked up in the main bundle, so your app's `Localizable` works with no extra code:

```swift
DSButtonModel(title: "Continue")
```

From a framework or a package module, pass that module's bundle:

```swift
DSButtonModel(title: LocalizedStringResource("Continue", bundle: #bundle))
```

## Topics

### Components

- ``DSButton``
- ``DSCarousel``
- ``DSIconButton``
- ``DSCard``
- ``DSField``
- ``DSImage``
- ``DSText``
- ``DSBackground``
- ``DSCommonHeader``
- ``DSCommonHeaderModel``
- ``DSChildrenView``
- ``DSSheetModel``
- ``DSDialogModel``
- ``DSLottie``
- ``DSLottieModel``
- ``DSLottieSource``
- ``DSVideo``
- ``DSVideoModel``

### Styles

- ``DSButtonStyle``

### Foundations

- ``DSSpacing``
- ``DSRadius``
- ``DSHeight``
- ``DSWidth``

### Theme

- ``DSTheme``
- ``DSColors``
- ``DSTypography``
- ``DSFont``
- ``DSFontSize``
