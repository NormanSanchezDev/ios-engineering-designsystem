//
//  DSIconButton.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// A round button that shows only a symbol.
///
/// ## Overview
///
/// Use `DSIconButton` when the symbol is widely understood, such as close, share or favorite.
/// Otherwise use ``DSButton``, which shows a title.
///
/// ```swift
/// DSIconButton(
///     model: DSIconButtonModel(
///         systemImage: "heart",
///         accessibilityLabel: "Add to favorites"
///     ),
///     action: addFavorite
/// )
/// ```
///
/// ## Accessibility
///
/// The label is required and is what VoiceOver reads. The button grows with Dynamic Type
/// and never goes below the platform's comfortable target size.
///
/// ## Platforms
///
/// Shares ``DSButtonStyle``: Liquid Glass and press animation, except the tertiary variant,
/// which has no surface. visionOS uses its glass background.
public struct DSIconButton: View {

    @Environment(\.dsTheme) private var theme

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @ScaledMetric private var side = DSHeight.minimumTarget

    private let model: DSIconButtonModel
    private let action: () -> Void

    /// Creates an icon button.
    ///
    /// - Parameters:
    ///   - model: The symbol, label, variant and loading state.
    ///   - action: Performed when the person activates the button.
    public init(model: DSIconButtonModel, action: @escaping () -> Void) {
        self.model = model
        self.action = action
    }

    public var body: some View {
        Button(role: model.type.role, action: action) {
            symbol
                .font(theme.typography.title)
                .frame(width: side, height: side)
        }
        .buttonStyle(DSButtonStyle(type: model.type, isIconOnly: true))
        .disabled(model.isLoading)
        .accessibilityLabel(Text(model.accessibilityLabel))
        .animation(reduceMotion ? nil : DSAnimation.standard, value: model.isLoading)
    }

    @ViewBuilder
    private var symbol: some View {
        if model.isLoading {
            ProgressView()
        } else {
            Image(systemName: model.systemImage)
                .accessibilityHidden(true)
        }
    }
}

#if DEBUG

#Preview("DSIconButton · Interactive") {
    @Previewable @State var lastTapped = "Nothing yet"
    @Previewable @State var isLoading = false
    DSPreviewCanvas(showsBackdrop: true) {
        Text(verbatim: "Last tapped: \(lastTapped)")
        HStack(spacing: DSSpacing.spacing12) {
            DSIconButton(
                model: DSIconButtonModel(
                    systemImage: "plus",
                    accessibilityLabel: "Add",
                    type: .primary
                )
            ) {
                lastTapped = "Add"
            }
            DSIconButton(
                model: DSIconButtonModel(
                    systemImage: "heart",
                    accessibilityLabel: "Favorite"
                )
            ) {
                lastTapped = "Favorite"
            }
            DSIconButton(
                model: DSIconButtonModel(
                    systemImage: "ellipsis",
                    accessibilityLabel: "More",
                    type: .tertiary
                )
            ) {
                lastTapped = "More"
            }
            DSIconButton(
                model: DSIconButtonModel(
                    systemImage: "trash",
                    accessibilityLabel: "Delete",
                    type: .destructive
                )
            ) {
                lastTapped = "Delete"
            }
            DSIconButton(
                model: DSIconButtonModel(
                    systemImage: "square.and.arrow.up",
                    accessibilityLabel: "Share",
                    type: .floating
                )
            ) {
                lastTapped = "Share"
            }
        }
        Toggle("Loading", isOn: $isLoading)
        DSIconButton(
            model: DSIconButtonModel(
                systemImage: "arrow.clockwise",
                accessibilityLabel: "Reload",
                isLoading: isLoading
            )
        ) {
            lastTapped = "Reload"
        }
    }
}

#Preview("DSIconButton · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSIconButton(
            model: DSIconButtonModel(systemImage: "xmark", accessibilityLabel: "Close"),
            action: {}
        )
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#endif
