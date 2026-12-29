//
//  DSHeaderModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// The content of a ``DSHeaderView``.
public struct DSHeaderModel {

    let title: DSHeaderTitle
    let titleColor: Color?
    let subtitle: LocalizedStringResource
    let subtitleColor: Color?
    let type: DSHeaderType

    /// Creates a header configuration with a fixed title.
    ///
    /// - Parameters:
    ///   - title: The main heading.
    ///   - subtitle: The supporting heading.
    ///   - type: The visual hierarchy of the header.
    ///   - titleColor: The color of the title. `nil` uses the primary text color of the theme.
    ///   - subtitleColor: The color of the subtitle. `nil` uses the secondary text color of the theme.
    public init(
        title: LocalizedStringResource,
        titleColor: Color? = nil,
        subtitle: LocalizedStringResource,
        subtitleColor: Color? = nil,
        type: DSHeaderType = .primary,
    ) {
        self.title = .text(title)
        self.subtitle = subtitle
        self.type = type
        self.titleColor = titleColor
        self.subtitleColor = subtitleColor
    }

    /// Creates a header configuration whose title can be animated.
    ///
    /// - Parameters:
    ///   - title: The main heading, fixed or animated.
    ///   - subtitle: The supporting heading.
    ///   - type: The visual hierarchy of the header.
    ///   - titleColor: The color of the title. `nil` uses the primary text color of the theme.
    ///   - subtitleColor: The color of the subtitle. `nil` uses the secondary text color of the theme.
    public init(
        title: DSHeaderTitle,
        subtitle: LocalizedStringResource,
        type: DSHeaderType = .primary,
        titleColor: Color? = nil,
        subtitleColor: Color? = nil,
    ) {
        self.title = title
        self.subtitle = subtitle
        self.type = type
        self.subtitleColor = subtitleColor
        self.titleColor = titleColor
    }
}
