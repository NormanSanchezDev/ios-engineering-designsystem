//
//  DSScrimEdge.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

/// Where the black fade of ``DSImageBackground`` and ``DSVideoBackground`` is strongest.
public enum DSScrimEdge: Sendable {

    /// Darkest at the top, fading to clear toward the bottom.
    case top

    /// Darkest at the bottom, fading to clear toward the top.
    case bottom

    /// The same darkness everywhere, with no fade.
    case all
}
