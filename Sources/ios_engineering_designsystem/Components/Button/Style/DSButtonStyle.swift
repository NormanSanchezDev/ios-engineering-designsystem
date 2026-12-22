//
//  DSButtonStyle.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// The look and press feedback of Design System buttons.
///
/// ## Overview
///
/// ``DSButton`` already applies it. Use it directly to give the same look to a `Button`
/// with a custom label.
///
/// ```swift
/// Button("Share", action: share)
///     .buttonStyle(DSButtonStyle(type: .secondary))
/// ```
///
/// The button hugs its label. Apply `buttonSizing(.flexible)` to fill the available width.
///
/// ## Accessibility
///
/// With Reduce Motion the button does not scale and only dims while pressed.
///
/// ## Platforms
///
/// Liquid Glass on iOS, macOS and watchOS. visionOS uses its glass background and hover effect.
public struct DSButtonStyle: ButtonStyle {

    @Environment(\.dsTheme) private var theme

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @Environment(\.isEnabled) private var isEnabled

    @Environment(\.buttonSizing) private var buttonSizing

    private let type: DSButtonType
    private let isIconOnly: Bool

    /// Creates a button style.
    ///
    /// - Parameter type: The semantic variant.
    public init(type: DSButtonType) {
        self.init(type: type, isIconOnly: false)
    }

    init(type: DSButtonType, isIconOnly: Bool) {
        self.type = type
        self.isIconOnly = isIconOnly
    }

    /// Builds the styled button.
    ///
    /// - Parameter configuration: The label and press state.
    public func makeBody(configuration: Configuration) -> some View {
        surface(configuration.label)
            .opacity(opacity(isPressed: configuration.isPressed))
            .scaleEffect(configuration.isPressed && !reduceMotion ? DSAnimation.pressedScale : 1)
            .animation(reduceMotion ? nil : DSAnimation.press, value: configuration.isPressed)
    }

    @ViewBuilder
    private func surface(_ label: Configuration.Label) -> some View {
        let content = label
            .foregroundStyle(foreground)
            .tint(foreground)
            .padding(.horizontal, isIconOnly ? 0 : DSSpacing.spacing16)
            .frame(maxWidth: maximumWidth)
            .contentShape(.capsule)
        if type == .tertiary {
            content
        } else {
            content
                .dsGlassSurface(tint: tint)
        }
    }

    private var maximumWidth: CGFloat? {
        buttonSizing == .flexible && !isIconOnly ? .infinity : nil
    }

    private var tint: Color? {
        switch type {
        case .primary:
            theme.colors.primary
        case .destructive:
            theme.colors.error
        case .secondary, .tertiary, .floating:
            nil
        }
    }

    private var foreground: Color {
        switch type {
        case .primary:
            theme.colors.onPrimary
        case .destructive:
            theme.colors.onError
        case .secondary, .tertiary:
            theme.colors.primary
        case .floating:
            theme.colors.textPrimary
        }
    }

    private func opacity(isPressed: Bool) -> Double {
        if !isEnabled {
            return DSOpacity.disabled
        }
        return isPressed ? DSOpacity.pressed : 1
    }
}

#if DEBUG

#Preview("DSButtonStyle · Custom label") {
    @Previewable @State var count = 0
    DSPreviewCanvas(showsBackdrop: true) {
        Button {
            count += 1
        } label: {
            Label("Pressed \(count) times", systemImage: "hand.tap")
                .frame(minHeight: DSHeight.minimumTarget)
        }
        .buttonStyle(DSButtonStyle(type: .floating))
    }
}

#endif
