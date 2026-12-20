//
//  DSFieldModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Configuration of ``DSField``.
public struct DSFieldModel {

    let title: LocalizedStringResource
    let prompt: LocalizedStringResource?
    let type: DSFieldType
    let errorMessage: LocalizedStringResource?

    /// Creates a field configuration.
    ///
    /// - Parameters:
    ///   - title: Names the value being entered.
    ///   - prompt: Example shown while the field is empty.
    ///   - type: The kind of value.
    ///   - errorMessage: Explains why the value is not valid.
    public init(
        title: LocalizedStringResource,
        prompt: LocalizedStringResource? = nil,
        type: DSFieldType = .text,
        errorMessage: LocalizedStringResource? = nil
    ) {
        self.title = title
        self.prompt = prompt
        self.type = type
        self.errorMessage = errorMessage
    }
}
