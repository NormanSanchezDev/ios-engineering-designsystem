//
//  DSButtonModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Configuration of ``DSButton``.
/// Creates a button configuration.
///
/// - Parameters:
///   - title: The action the button performs.
///   - type: The semantic variant.
///   - systemImage: A decorative SF Symbol shown before the title.
///   - isLoading: Whether the action is in progress.
public struct DSButtonModel {
    let title: LocalizedStringResource
    let type: DSButtonType
    let systemImage: String?
    let isLoading: Bool

    /// Creates a button configuration.
    public init(
        title: LocalizedStringResource,
        type: DSButtonType = .primary,
        systemImage: String? = nil,
        isLoading: Bool = false
    ) {
        self.title = title
        self.type = type
        self.systemImage = systemImage
        self.isLoading = isLoading
    }
}
