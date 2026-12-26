//
//  DSLabelModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

import SwiftUI

/// Configuration of ``DSLabel``.
public struct DSLabelModel {

    let text: LocalizedStringResource
    let iconSystemName: String?
    let type: DSLabelType

    /// Creates a status label configuration.
    ///
    /// - Parameters:
    ///   - text: The message, localized in the bundle it belongs to.
    ///   - iconSystemName: An SF Symbol. `nil` uses the symbol of the type.
    ///   - type: The meaning of the message.
    public init(
        _ text: LocalizedStringResource,
        iconSystemName: String? = nil,
        type: DSLabelType = .error
    ) {
        self.text = text
        self.iconSystemName = iconSystemName
        self.type = type
    }

    var symbol: String {
        iconSystemName ?? type.symbol
    }
}
