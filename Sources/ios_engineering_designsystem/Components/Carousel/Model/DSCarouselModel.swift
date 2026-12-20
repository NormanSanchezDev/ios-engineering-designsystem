//
//  DSCarouselModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Configuration of ``DSCarousel``.
public struct DSCarouselModel {

    let axis: Axis
    let itemSize: DSCarouselItemSize
    let snapsToItems: Bool
    let showsIndicators: Bool

    /// Creates a carousel configuration.
    ///
    /// - Parameters:
    ///   - axis: The scrolling direction.
    ///   - itemSize: How much of the visible area each item takes.
    ///   - snapsToItems: Whether scrolling stops aligned to an item.
    ///   - showsIndicators: Whether the scroll indicators are visible.
    public init(
        axis: Axis = .horizontal,
        itemSize: DSCarouselItemSize = .intrinsic,
        snapsToItems: Bool = true,
        showsIndicators: Bool = false
    ) {
        self.axis = axis
        self.itemSize = itemSize
        self.snapsToItems = snapsToItems
        self.showsIndicators = showsIndicators
    }
}
