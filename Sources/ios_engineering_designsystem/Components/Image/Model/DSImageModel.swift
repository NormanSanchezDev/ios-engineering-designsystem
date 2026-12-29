//
//  DSImageModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Configuration of ``DSImage``.
public struct DSImageModel {

    let url: URL?
    let sourceName: String?
    let type: DSImageType
    let accessibilityLabel: LocalizedStringResource?

    /// Creates a remote image configuration.
    ///
    /// - Parameters:
    ///   - url: The image address. `nil` shows the failure placeholder.
    ///   - sourceName: An image of the Design System asset catalog, shown instead of `url`.
    ///   - type: The semantic variant.
    ///   - accessibilityLabel: Describes the image. `nil` marks it as decorative.
    public init(
        url: URL?,
        sourceName: String? = nil,
        type: DSImageType = .banner,
        accessibilityLabel: LocalizedStringResource? = nil
    ) {
        self.sourceName = sourceName
        self.url = url
        self.type = type
        self.accessibilityLabel = accessibilityLabel
    }
}
