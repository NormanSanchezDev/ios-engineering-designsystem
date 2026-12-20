//
//  DSCardButtonStyle.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// The press feedback of a tappable ``DSCard``.
struct DSCardButtonStyle: ButtonStyle {

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(configuration.isPressed ? DSOpacity.pressed : 1)
            .scaleEffect(configuration.isPressed && !reduceMotion ? DSAnimation.pressedSurfaceScale : 1)
            .animation(reduceMotion ? nil : DSAnimation.press, value: configuration.isPressed)
    }
}
