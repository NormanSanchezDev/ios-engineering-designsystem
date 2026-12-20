//
//  DSAnimation.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// The shared motion scale.
public enum DSAnimation: Sendable {

    static let press: Animation = .spring(duration: 0.25, bounce: 0.4)

    static let standard: Animation = .easeInOut(duration: 0.25)

    static let ambient: Animation = .easeInOut(duration: 14)
        .repeatForever(autoreverses: true)

    static let pressedScale: CGFloat = 0.94

    static let pressedSurfaceScale: CGFloat = 0.98
}
