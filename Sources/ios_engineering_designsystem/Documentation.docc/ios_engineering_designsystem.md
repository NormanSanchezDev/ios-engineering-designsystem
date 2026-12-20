# ``ios_engineering_designsystem``

Reusable SwiftUI components with semantic tokens and an injectable theme.

## Overview

Components read colors and typography from ``DSTheme``. Apply a custom theme to a view
hierarchy with the `dsTheme(_:)` modifier.

```swift
ContentView()
    .dsTheme(DSTheme(typography: DSTypography(title: .title2)))
```

## Topics

### Components

- ``DSButton``
- ``DSCard``
- ``DSField``
- ``DSImage``

### Styles

- ``DSButtonStyle``

### Foundations

- ``DSSpacing``
- ``DSRadius``
- ``DSHeight``

### Theme

- ``DSTheme``
- ``DSColors``
- ``DSTypography``
