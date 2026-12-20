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
    let type: DSImageType
    let accessibilityLabel: LocalizedStringResource?

    /// Creates a remote image configuration.
    ///
    /// - Parameters:
    ///   - url: The image address. `nil` shows the failure placeholder.
    ///   - type: The semantic variant.
    ///   - accessibilityLabel: Describes the image. `nil` marks it as decorative.
    public init(
        url: URL?,
        type: DSImageType = .banner,
        accessibilityLabel: LocalizedStringResource? = nil
    ) {
        self.url = url
        self.type = type
        self.accessibilityLabel = accessibilityLabel
    }
}
