//
//  DSOpacity.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// The shared opacity scale.
///
/// ## Overview
///
/// Use these values so your views dim the same way the components do.
///
/// ```swift
/// content
///     .opacity(isEnabled ? 1 : DSOpacity.disabled)
/// ```
public enum DSOpacity: Sendable {

    /// A layer that keeps text readable over an image.
    public static let scrim: Double = 0.9

    /// The default black fade over ``DSImageBackground``.
    public static let mediaScrim: Double = 0.6

    static let mediaScrimColor: Color = .black

    static let mediaScrimContent: Color = .white

    /// A control while it is pressed.
    public static let pressed: Double = 0.85

    /// A control that cannot be used.
    public static let disabled: Double = 0.6

    /// The first gradient color of ``DSBackground`` in Light.
    public static let ambientStartLight: Double = 0.05

    /// The first gradient color of ``DSBackground`` in Dark.
    public static let ambientStartDark: Double = 0.07

    /// The last gradient color of ``DSBackground`` in Light.
    public static let ambientEndLight: Double = 0.08

    /// The last gradient color of ``DSBackground`` in Dark.
    public static let ambientEndDark: Double = 0.20

    /// The primary glow of ``DSBackground`` in Light.
    public static let primaryGlowLight: Double = 0.10

    /// The primary glow of ``DSBackground`` in Dark.
    public static let primaryGlowDark: Double = 0.34

    /// The accent glow of ``DSBackground`` in Light.
    public static let accentGlowLight: Double = 0.06

    /// The second glow of ``DSBackground`` in Dark.
    public static let accentGlowDark: Double = 0.90

    /// The middle of a glow of ``DSBackground``, which softens its edge.
    public static let glowFalloff: Double = 0.4

    /// The default black layer over the whole video of ``DSVideoBackground``.
    public static let darkness: Double = 0.8
}
