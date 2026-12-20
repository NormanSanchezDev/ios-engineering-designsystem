//
//  DSFieldModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Configuration of ``DSField``.
public struct DSFieldModel {

    let title: LocalizedStringKey
    let prompt: LocalizedStringKey?
    let type: DSFieldType
    let errorMessage: LocalizedStringKey?

    /// Creates a field configuration.
    ///
    /// - Parameters:
    ///   - title: Names the value being entered.
    ///   - prompt: Example shown while the field is empty.
    ///   - type: The kind of value.
    ///   - errorMessage: Explains why the value is not valid.
    public init(
        title: LocalizedStringKey,
        prompt: LocalizedStringKey? = nil,
        type: DSFieldType = .text,
        errorMessage: LocalizedStringKey? = nil
    ) {
        self.title = title
        self.prompt = prompt
        self.type = type
        self.errorMessage = errorMessage
    }
}
