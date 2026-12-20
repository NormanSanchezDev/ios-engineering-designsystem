//
//  DSProviderStyle.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

/// The color mode of a ``DSButtonProvider``.
///
/// Apple and Google offer light, neutral and dark buttons. Facebook and LinkedIn
/// have one blue button, so they ignore this value.
public enum DSProviderStyle: Sendable {

    /// Light in Light appearance and dark in Dark appearance.
    case automatic

    /// White button. Apple draws it with an outline.
    case light

    /// Light gray for Google, white without outline for Apple.
    case neutral

    /// Dark button.
    case dark
}
