//
//  DSCommonHeaderModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

/// The content of a ``DSCommonHeader``.
public struct DSCommonHeaderModel {

    let title: LocalizedStringResource
    let subtitle: LocalizedStringResource

    /// Creates a header configuration.
    ///
    /// - Parameters:
    ///   - title: The main heading.
    ///   - subtitle: The supporting heading.
    public init(title: LocalizedStringResource, subtitle: LocalizedStringResource) {
        self.title = title
        self.subtitle = subtitle
    }
}
