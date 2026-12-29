//
//  DSTextModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Configuration of ``DSText``.
public struct DSTextModel {

    let text: LocalizedStringResource
    let textType: DSTextType
    let color: Color?

    /// Creates a text configuration.
    ///
    /// - Parameters:
    ///   - text: The string shown, localized in the bundle it belongs to.
    ///   - textType: The semantic style.
    ///   - color: The text color. `nil` inherits the foreground style.
    public init(
        text: LocalizedStringResource,
        textType: DSTextType,
        color: Color? = nil
    ) {
        self.text = text
        self.textType = textType
        self.color = color
    }
}
