//
//  DSFieldInputConfiguration.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

import SwiftUI

extension View {

    /// Sets the keyboard, content type and capitalization that fit a field type.
    ///
    /// - Parameter type: The kind of value being edited.
    func dsFieldInputConfiguration(for type: DSFieldType) -> some View {
        dsFieldContentType(for: type)
            .dsFieldKeyboard(for: type)
    }

    @ViewBuilder
    private func dsFieldContentType(for type: DSFieldType) -> some View {
        switch type {
        case .email:
            textContentType(.emailAddress)
        case .password:
            textContentType(.password)
        case .phone:
            textContentType(.telephoneNumber)
        case .text, .dateOfBirth:
            self
        }
    }

    @ViewBuilder
    private func dsFieldKeyboard(for type: DSFieldType) -> some View {
        #if os(iOS) || os(visionOS)
        keyboardType(type.keyboardType)
            .textInputAutocapitalization(type == .email ? .never : nil)
        #else
        self
        #endif
    }
}

#if os(iOS) || os(visionOS)

extension DSFieldType {

    /// The keyboard that fits the value.
    var keyboardType: UIKeyboardType {
        switch self {
        case .text, .password:
            .default
        case .email:
            .emailAddress
        case .dateOfBirth:
            .numberPad
        case .phone:
            .phonePad
        }
    }
}

#endif
