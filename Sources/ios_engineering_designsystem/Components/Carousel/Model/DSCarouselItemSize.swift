//
//  DSCarouselItemSize.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// How much of the visible area each item of ``DSCarousel`` takes.
public enum DSCarouselItemSize: Sendable {

    /// Each item keeps its own size, such as icons or thumbnails.
    case intrinsic

    /// Each item takes most of the area and lets the next one show, such as cards.
    case prominent

    /// Each item takes the whole area.
    case page

    var fraction: (count: Int, span: Int)? {
        switch self {
        case .intrinsic:
            nil
        case .prominent:
            (count: 5, span: 4)
        case .page:
            (count: 1, span: 1)
        }
    }
}
