//
//  DSButtonType.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Semantic variants of ``DSButton``.
public enum DSButtonType: Sendable {

    /// The main action of a screen.
    case primary

    /// An alternative action.
    case secondary

    /// A low emphasis action.
    case tertiary

    /// An action that removes data.
    case destructive

    /// An action floating above content.
    case floating

    var role: ButtonRole? {
        self == .destructive ? .destructive : nil
    }
}
