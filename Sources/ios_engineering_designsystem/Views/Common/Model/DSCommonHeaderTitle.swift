//
//  DSCommonHeaderTitle.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 21/12/26.
//

import Foundation

/// The title of a ``DSCommonHeader``.
public enum DSCommonHeaderTitle {

    /// A fixed title.
    case text(LocalizedStringResource)

    /// A title that changes from one string to the next, drawn with ``DSAnimatedText``.
    ///
    /// - Parameters:
    ///   - texts: The strings shown in turn.
    ///   - type: How one string is replaced by the next.
    ///   - interval: How long each string stays on screen.
    case animated(
        texts: [LocalizedStringResource],
        type: DSAnimatedTextType = .flip,
        interval: Duration = DSAnimation.textInterval
    )
}
