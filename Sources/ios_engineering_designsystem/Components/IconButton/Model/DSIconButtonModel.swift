//
//  DSIconButtonModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Configuration of ``DSIconButton``.
public struct DSIconButtonModel {

    let systemImage: String
    let accessibilityLabel: LocalizedStringResource
    let type: DSButtonType
    let isLoading: Bool

    /// Creates an icon button configuration.
    ///
    /// - Parameters:
    ///   - systemImage: The SF Symbol shown.
    ///   - accessibilityLabel: What the button does, read by VoiceOver.
    ///   - type: The semantic variant.
    ///   - isLoading: Shows progress and ignores taps.
    public init(
        systemImage: String,
        accessibilityLabel: LocalizedStringResource,
        type: DSButtonType = .secondary,
        isLoading: Bool = false
    ) {
        self.systemImage = systemImage
        self.accessibilityLabel = accessibilityLabel
        self.type = type
        self.isLoading = isLoading
    }
}
