//
//  DSButton.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// A button that performs an action, with semantic variants and a loading state.
///
/// ## Overview
///
/// Use `DSButton` for actions. To navigate between destinations use `NavigationLink`.
/// While `isLoading` is `true` the button shows a progress indicator and ignores taps.
///
/// ```swift
/// DSButton(
///     model: DSButtonModel(
///         title: "Continue",
///         type: .primary
///     ),
///     action: onContinue
/// )
/// ```
///
/// The button hugs its title. To fill the available width with a margin, use the SwiftUI
/// `buttonSizing(_:)` modifier. A `frame(maxWidth: .infinity)` around the button enlarges only
/// its container, not its surface.
///
/// ```swift
/// DSButton(model: DSButtonModel(title: "Continue"), action: onContinue)
///     .buttonSizing(.flexible)
///     .padding(DSSpacing.spacing16)
/// ```
///
/// ## Accessibility
///
/// VoiceOver reads the title, also while loading. The system image is decorative.
///
/// ## Platforms
///
/// Every variant except ``DSButtonType/tertiary`` sits on Liquid Glass through ``DSButtonStyle``,
/// with a spring press animation. visionOS uses its glass background.
public struct DSButton: View {

    @Environment(\.dsTheme) private var theme

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let model: DSButtonModel
    private let action: () -> Void

    /// Creates a button.
    ///
    /// - Parameters:
    ///   - model: The title, variant, image and loading state.
    ///   - action: Performed when the person activates the button.
    public init(model: DSButtonModel, action: @escaping () -> Void) {
        self.model = model
        self.action = action
    }

    public var body: some View {
        Button(role: model.type.role, action: action) {
            label
        }
        .buttonStyle(DSButtonStyle(type: model.type))
        .disabled(model.isLoading)
        .animation(reduceMotion ? nil : DSAnimation.standard, value: model.isLoading)
    }

    private var label: some View {
        HStack(spacing: DSSpacing.spacing8) {
            if model.isLoading {
                ProgressView()
            } else if let systemImage = model.systemImage {
                Image(systemName: systemImage)
                    .accessibilityHidden(true)
            }
            Text(model.title)
        }
        .font(theme.typography.label)
        .frame(minHeight: DSHeight.minimumTarget)
    }
}

#if DEBUG

#Preview("DSButton · Interactive") {
    @Previewable @State var lastTapped = "Nothing yet"
    @Previewable @State var isLoading = false
    DSPreviewCanvas(showsBackdrop: true) {
        Text(verbatim: "Last tapped: \(lastTapped)")
        DSButton(model: DSButtonModel(title: "Primary")) {
            lastTapped = "Primary"
        }
        DSButton(model: DSButtonModel(title: "Secondary", type: .secondary)) {
            lastTapped = "Secondary"
        }
        DSButton(model: DSButtonModel(title: "Tertiary", type: .tertiary)) {
            lastTapped = "Tertiary"
        }
        DSButton(model: DSButtonModel(title: "Delete", type: .destructive)) {
            lastTapped = "Delete"
        }
        DSButton(model: DSButtonModel(title: "Floating", type: .floating)) {
            lastTapped = "Floating"
        }
        DSButton(model: DSButtonModel(title: "Full width")) {
            lastTapped = "Full width"
        }
        .buttonSizing(.flexible)
        .padding(DSSpacing.spacing16)
        Toggle("Loading", isOn: $isLoading)
        DSButton(model: DSButtonModel(title: "Save", isLoading: isLoading)) {
            lastTapped = "Save"
        }
    }
}

#Preview("DSButton · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSButton(
            model: DSButtonModel(
                title: "Continue to the next step",
                systemImage: "arrow.right"
            ),
            action: {}
        )
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#endif
