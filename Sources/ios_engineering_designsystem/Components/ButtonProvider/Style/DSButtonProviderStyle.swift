//
//  DSButtonProviderStyle.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// Draws a provider button with the fixed look its brand requires, and reacts to presses.
///
/// The surface is opaque and never uses Liquid Glass, because the providers forbid
/// changing the colors of their buttons.
struct DSButtonProviderStyle: ButtonStyle {

    @Environment(\.isEnabled) private var isEnabled

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    let palette: DSProviderBrand.Palette
    let shape: DSProviderShape

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(palette.content)
            .padding(.horizontal, DSProviderBrand.horizontalPadding)
            .frame(maxWidth: .infinity, minHeight: DSProviderBrand.height)
            .frame(minWidth: DSProviderBrand.minimumWidth)
            .background(palette.fill, in: outline)
            .overlay {
                stroke
            }
            .contentShape(outline)
            .frame(minHeight: DSHeight.minimumTarget)
            .opacity(opacity(isPressed: configuration.isPressed))
            .scaleEffect(configuration.isPressed && !reduceMotion ? DSAnimation.pressedScale : 1)
            .animation(reduceMotion ? nil : DSAnimation.press, value: configuration.isPressed)
    }

    private var outline: AnyShape {
        switch shape {
        case .rectangular:
            AnyShape(RoundedRectangle(cornerRadius: DSProviderBrand.cornerRadius))
        case .pill:
            AnyShape(Capsule())
        }
    }

    @ViewBuilder
    private var stroke: some View {
        if let color = palette.stroke {
            outline
                .stroke(color, lineWidth: DSProviderBrand.strokeWidth * 2)
                .clipShape(outline)
        }
    }

    private func opacity(isPressed: Bool) -> Double {
        if !isEnabled {
            return DSOpacity.disabled
        }
        return isPressed ? DSOpacity.pressed : 1
    }
}
