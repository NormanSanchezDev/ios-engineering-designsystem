//
//  DSAnimatedTextTransition.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 21/12/26.
//

import SwiftUI

/// The transition that replaces one text of ``DSAnimatedText`` with the next.
///
/// `phase.value` is -1 while the text is about to appear, 0 once it is on screen and 1 once it
/// has left, so one formula serves both the entering and the leaving text.
internal struct DSAnimatedTextTransition: Transition {

    let type: DSAnimatedTextType

    func body(content: Content, phase: TransitionPhase) -> some View {
        switch type {
        case .flip:
            flip(content, value: phase.value)
        case .fade:
            content
                .opacity(opacity(phase.value))
        case .slide:
            content
                .offset(y: -phase.value * DSAnimation.slideDistance)
                .opacity(opacity(phase.value))
        case .blur:
            content
                .blur(radius: abs(phase.value) * DSAnimation.textBlurRadius)
                .opacity(opacity(phase.value))
        case .scale:
            content
                .scaleEffect(1 - abs(phase.value) * (1 - DSAnimation.textScale))
                .opacity(opacity(phase.value))
        }
    }

    private func flip(_ content: Content, value: Double) -> some View {
        content
            .rotation3DEffect(
                .degrees(value * DSAnimation.flipAngle),
                axis: (x: 1, y: 0, z: 0),
                perspective: DSAnimation.flipPerspective
            )
            .opacity(opacity(value))
    }

    private func opacity(_ value: Double) -> Double {
        1 - abs(value)
    }
}
