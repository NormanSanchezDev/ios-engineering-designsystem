# ``ios_engineering_designsystem``

Reusable SwiftUI components with semantic tokens and an injectable theme.

## Overview

Import the module and use a component. Every component takes a model that describes it, so
`DSText` takes a ``DSTextModel`` and `DSButton` takes a ``DSButtonModel``.

```swift
import ios_engineering_designsystem

DSText(model: DSTextModel(text: "Monthly report", textType: .title))
```

Components read colors and typography from ``DSTheme``. Apply a custom theme to a view
hierarchy with the `dsTheme(_:)` modifier.

```swift
ContentView()
    .dsTheme(DSTheme(typography: DSTypography(title: .title2)))
```

Sheets and dialogs are shown with the `showDSSheet` and `showDSDialog` view modifiers, listed under
the extensions of `SwiftUI.View` at the bottom of this module.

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

### Text

- ``DSText``
- ``DSTextModel``
- ``DSTextType``

### Buttons

- ``DSButton``
- ``DSButtonModel``
- ``DSButtonType``
- ``DSButtonStyle``
- ``DSIconButton``
- ``DSIconButtonModel``

### Sign-in providers

- ``DSButtonProvider``
- ``DSButtonProviderModel``
- ``DSProvider``
- ``DSProviderLabel``
- ``DSProviderStyle``
- ``DSProviderShape``

### Containers

- ``DSCard``
- ``DSCardModel``
- ``DSCardType``
- ``DSCardBackground``
- ``DSCarousel``
- ``DSCarouselModel``
- ``DSCarouselItemSize``
- ``DSBackground``
- ``DSImageBackground``
- ``DSImageBackgroundModel``
- ``DSVideoBackground``
- ``DSVideoBackgroundModel``
- ``DSVideoSource``
- ``DSVideoAsset``
- ``DSScrimEdge``
- ``DSChildrenView``
- ``DSHeaderView``
- ``DSHeaderModel``
- ``DSHeaderTitle``
- ``DSHeaderType``

### Status

- ``DSLabel``
- ``DSLabelModel``
- ``DSLabelType``

### Input and media

- ``DSField``
- ``DSFieldModel``
- ``DSFieldType``
- ``DSImage``
- ``DSImageModel``
- ``DSImageType``
- ``DSLottie``
- ``DSLottieModel``
- ``DSLottieSource``
- ``DSVideo``
- ``DSVideoModel``

### Sheets and dialogs

- ``DSSheetModel``
- ``DSDialogModel``
- ``DSAlertModel``

### Foundations

- ``DSSpacing``
- ``DSRadius``
- ``DSHeight``
- ``DSWidth``
- ``DSOpacity``
- ``DSAnimation``
- ``DSShapes``
- ``DSFontSize``

### Theme

- ``DSTheme``
- ``DSColors``
- ``DSTypography``
- ``DSFont``

### Utilities

- ``LoremGenerator``

### Components

- ``DSAnimatedText``
