//
//  DSCarouselScrollBehavior.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Aligns scrolling to items only when snapping is enabled.
struct DSCarouselScrollBehavior: ScrollTargetBehavior {

    let isEnabled: Bool

    func updateTarget(_ target: inout ScrollTarget, context: TargetContext) {
        if isEnabled {
            ViewAlignedScrollTargetBehavior()
                .updateTarget(&target, context: context)
        }
    }
}
