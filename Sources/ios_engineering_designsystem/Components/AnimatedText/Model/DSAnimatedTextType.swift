//
//  DSAnimatedTextType.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 21/12/26.
//

/// The ways ``DSAnimatedText`` changes from one text to the next.
///
/// With Reduce Motion enabled every type is replaced by ``fade``.
public enum DSAnimatedTextType: Sendable, CaseIterable {

    /// The text turns around its horizontal axis, like a split-flap board.
    case flip

    /// The text dissolves into the next one.
    case fade

    /// The text moves up and out while the next one rises from below.
    case slide

    /// The text blurs out while the next one comes into focus.
    case blur

    /// The text shrinks away while the next one grows in.
    case scale
}
