//
//  DSFieldInputTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

#if os(iOS) || os(visionOS)

import SwiftUI
import Testing
@testable import ios_engineering_designsystem

@Suite("Field input")
@MainActor
struct DSFieldInputTests {

    @Test(
        "Given a field type, when choosing the keyboard, then it matches the value",
        arguments: [
            (DSFieldType.text, UIKeyboardType.default),
            (DSFieldType.email, UIKeyboardType.emailAddress),
            (DSFieldType.password, UIKeyboardType.default),
            (DSFieldType.dateOfBirth(invalidMessage: "Invalid"), UIKeyboardType.numberPad),
            (DSFieldType.phone, UIKeyboardType.phonePad)
        ]
    )
    func keyboard(
        type: DSFieldType,
        expected: UIKeyboardType
    ) {
        let result = type.keyboardType

        #expect(result == expected)
    }
}

#endif
