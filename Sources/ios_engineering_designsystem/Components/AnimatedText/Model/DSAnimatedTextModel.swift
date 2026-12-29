//
//  DSAnimatedTextModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 21/12/26.
//

import SwiftUI

/// Configuration of ``DSAnimatedText``.
public struct DSAnimatedTextModel {

    let texts: [LocalizedStringResource]
    let textType: DSTextType
    let type: DSAnimatedTextType
    let interval: Duration

    /// Creates an animated text configuration.
    ///
    /// - Parameters:
    ///   - texts: The strings shown in turn, each localized in the bundle it belongs to.
    ///   - textType: The semantic style of every string.
    ///   - type: How one string is replaced by the next.
    ///   - interval: How long each string stays on screen. Defaults to ``DSAnimation/textInterval``.
    ///     Zero or less keeps the first string.
    public init(
        texts: [LocalizedStringResource],
        textType: DSTextType,
        type: DSAnimatedTextType = .flip,
        interval: Duration = DSAnimation.textInterval
    ) {
        self.texts = texts
        self.textType = textType
        self.type = type
        self.interval = interval
    }

    var cycles: Bool {
        texts.count > 1 && interval > .zero
    }

    func index(after index: Int) -> Int {
        guard !texts.isEmpty else {
            return 0
        }
        return (index + 1) % texts.count
    }

    func resolvedIndex(_ index: Int) -> Int {
        guard !texts.isEmpty else {
            return 0
        }
        let remainder = index % texts.count
        return remainder < 0 ? remainder + texts.count : remainder
    }
}
