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

    /// The crossfade from one video to the next in ``DSVideoBackground``.
    public static let mediaChange: Animation = .easeInOut(duration: mediaChangeDuration)

    /// The seconds the crossfade of ``mediaChange`` lasts.
    public static let mediaChangeDuration: TimeInterval = 0.8

    /// The change from one text to the next in ``DSAnimatedText``.
    public static let textChange: Animation = .smooth(duration: 0.6)

    /// The time a text stays on screen in ``DSAnimatedText`` before the next one replaces it.
    public static let textInterval: Duration = .seconds(3)

    /// The angle, in degrees, a text is turned to when it enters or leaves with the flip.
    public static let flipAngle: Double = 90

    /// The perspective of the flip. A larger value flattens it.
    public static let flipPerspective: CGFloat = 0.5

    /// The distance, in points, a text travels when it enters or leaves with the slide.
    public static let slideDistance: CGFloat = 24

    /// The blur radius of a text that enters or leaves with the blur.
    public static let textBlurRadius: CGFloat = 12

    /// The scale of a text that enters or leaves with the scale.
    public static let textScale: CGFloat = 0.6

    /// The scale of a pressed control.
    public static let pressedScale: CGFloat = 0.94

    /// The scale of a pressed surface, such as a card.
    public static let pressedSurfaceScale: CGFloat = 0.98
}
