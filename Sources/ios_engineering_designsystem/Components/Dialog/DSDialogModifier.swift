//
//  DSDialogModifier.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

struct DSDialogModifier: ViewModifier {

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @Environment(\.dsTheme) private var theme

    @Binding var isShowing: Bool

    let model: DSDialogModel
    let onPrimary: () -> Void
    let onSecondary: () -> Void

    func body(content: Content) -> some View {
        content
            .disabled(isShowing)
            .accessibilityHidden(isShowing)
            .overlay {
                ZStack {
                    if isShowing {
                        Rectangle()
                            .fill(theme.colors.overlay)
                            .ignoresSafeArea()
                            .transition(.opacity)

                        dialog
                    }
                }
                .animation(DSAnimation.standard, value: isShowing)
            }
    }

    private var dialog: some View {
        DSDialog(
            model: model,
            onPrimary: {
                dismiss(performing: onPrimary)
            },
            onSecondary: {
                dismiss(performing: onSecondary)
            }
        )
        .accessibilityAddTraits(.isModal)
        .accessibilityAction(.escape) {
            dismiss(performing: model.secondaryButton == nil ? {} : onSecondary)
        }
        .transition(reduceMotion ? .opacity : .scale(scale: DSAnimation.pressedScale).combined(with: .opacity))
    }

    private func dismiss(performing action: () -> Void) {
        isShowing = false
        action()
    }
}
