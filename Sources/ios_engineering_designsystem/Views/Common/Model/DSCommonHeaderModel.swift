//
//  DSCommonHeaderModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

/// The content of a ``DSCommonHeader``.
public struct DSCommonHeaderModel {

    let title: DSCommonHeaderTitle
    let subtitle: LocalizedStringResource

    /// Creates a header configuration with a fixed title.
    ///
    /// - Parameters:
    ///   - title: The main heading.
    ///   - subtitle: The supporting heading.
    public init(title: LocalizedStringResource, subtitle: LocalizedStringResource) {
        self.title = .text(title)
        self.subtitle = subtitle
    }

    /// Creates a header configuration whose title can be animated.
    ///
    /// - Parameters:
    ///   - title: The main heading, fixed or animated.
    ///   - subtitle: The supporting heading.
    public init(title: DSCommonHeaderTitle, subtitle: LocalizedStringResource) {
        self.title = title
        self.subtitle = subtitle
    }
}
