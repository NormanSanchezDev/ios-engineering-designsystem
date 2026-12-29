//
//  DSAlertTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 23/12/26.
//

import SwiftUI
import Testing
@testable import ios_engineering_designsystem

@MainActor
@Suite("Alert")
struct DSAlertTests {

    @Test("Given an alert, when building its dialog, then it has one dismiss button")
    func dialog() {
        let model = DSAlertModel(
            title: "Title",
            isPresented: .constant(true)
        )

        #expect(model.dialog.message == nil)
        #expect(model.dialog.secondaryButton == nil)
        #expect(model.dialog.primaryButton.title.key == "OK")
    }
}
