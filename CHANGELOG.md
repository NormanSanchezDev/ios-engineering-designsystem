# Changelog

All notable changes to this package are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org). While the version is below 1.0, a minor release may break the API.

## [Unreleased]

### Changed

- New default palette in Light and Dark: forest, sand and amber. `DSColors` adds roles for pressed, container, icon, border, state and skeleton colors, all optional in its initializer.
- `DSField` highlights its edge when focused and dialogs dim the screen with `overlay`.
- `DSBackground` is flat, with a faint dot grid: no gradients and no animation.
- Darken the default `error`, `warning` and `success` colors so they reach 4.5:1 over their containers.
- Dialogs use `surfaceElevated` and cards and dialogs draw their edge with `separator`.
- Destructive buttons draw their label with `onError`.
- The content of `DSImageBackground` and `DSVideoBackground` always uses the dark appearance.

### Added

- `DSFieldType.phone`: `DSField` masks ten digits as `(##) ##-##-##-##` and binds the digits alone.
- `dsAlert(_:)` and `DSAlertModel`: a themed alert with a single dismiss button.
- `DSOpacity.darkness`: `DSVideoBackground` now darkens the whole video by default.
- `DSVideoBackground` crossfades through several videos with `DSVideoSource.designSystemFor(_:)`, with the `DSAnimation.mediaChange` token.
- `DSVideoAsset` adds `drinks`, `foodVideo1`, `foodVideo2`, `foodVideo3`, `mandado`, `shopping`, `toolsVideo1` and `toolsVideo2`.
- Complete `DSImageBackground` and `DSVideoBackground`: full screen media that fills without stretching, with a black fade set by `scrimOpacity` and `scrimEdge`, and the `DSOpacity.mediaScrim` token.
- `DSImageBackground` and `DSVideoBackground` take their content in a closure, and `DSVideoSource` reads videos from any bundle, a URL or the included `DSVideoAsset` videos.
- `DSButtonProvider` to sign in with Apple, Google, Facebook and LinkedIn, following each provider's branding guidelines. It ships the official Google, Facebook and LinkedIn logos and English and Spanish phrases, and sets `defaultLocalization` to English.
- Render HTML in `DSText`: bold, italic, links and line breaks. Links use the `link` color and nothing is underlined.
- Group every public symbol on the DocC landing page, add a getting-started overview and a Documentation section to the README.
- Colors `primaryContainer`, `onPrimaryContainer`, `onSecondary`, `surfaceElevated`, `textDisabled`, `link` and `separator`.
- Status colors `info`, `onSuccess`, `onWarning`, `onError`, `onInfo` and a `Container` color for each status.
- Contrast tests for every text pair of the palette and for control borders.
- **Breaking:** `DSColors.init` requires the new colors.

### Fixed

- `DSButton` and `DSButtonStyle` fill the available width with `buttonSizing(.flexible)`.

## [0.2.1] - 2026-12-20

### Fixed

- Apply the text type in DSText and document it.

## [0.2.0] - 2026-12-20

### Added

- README, changelog and license.
- Add DSIconButton and DSCarousel components.
- **Breaking:** Take component text as LocalizedStringResource so apps localize it.

## [0.1.1] - 2026-12-19

### Added

- `DSSpacing`, `DSRadius` and `DSHeight` values are public.

### Changed

- **Breaking:** `DSRadius.radious12` is renamed to `DSRadius.radius12`.

## [0.1.0] - 2026-12-19

### Added

- Components: `DSButton`, `DSCard`, `DSField`, `DSImage` and `DSText`.
- `DSButtonStyle` with Liquid Glass and press animation.
- Theming through `DSTheme`, `DSColors` and `DSTypography`.
- Previews, DocC documentation and a test plan.

[Unreleased]: https://github.com/NormanSanchezDev/ios-engineering-designsystem/compare/0.2.1...HEAD
[0.2.1]: https://github.com/NormanSanchezDev/ios-engineering-designsystem/compare/0.2.0...0.2.1
[0.2.0]: https://github.com/NormanSanchezDev/ios-engineering-designsystem/compare/0.1.1...0.2.0
[0.1.1]: https://github.com/NormanSanchezDev/ios-engineering-designsystem/compare/0.1.0...0.1.1
[0.1.0]: https://github.com/NormanSanchezDev/ios-engineering-designsystem/releases/tag/0.1.0
