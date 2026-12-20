//
//  DSAnimation.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// The shared motion scale.
///
/// ## Overview
///
/// Use these values so your views move like the components do. With Reduce Motion enabled,
/// remove scaling and movement.
///
/// ```swift
/// card
///     .scaleEffect(isPressed && !reduceMotion ? DSAnimation.pressedSurfaceScale : 1)
///     .animation(reduceMotion ? nil : DSAnimation.press, value: isPressed)
/// ```
public enum DSAnimation: Sendable {

    /// The spring of a press.
    public static let press: Animation = .spring(duration: 0.25, bounce: 0.4)

    /// A change of state, such as loading or appearing content.
    public static let standard: Animation = .easeInOut(duration: 0.25)

    /// The slow, endless movement of ``DSBackground``.
    public static let ambient: Animation = .easeInOut(duration: 14)
        .repeatForever(autoreverses: true)

    /// The scale of a pressed control.
    public static let pressedScale: CGFloat = 0.94

    /// The scale of a pressed surface, such as a card.
    public static let pressedSurfaceScale: CGFloat = 0.98
}
