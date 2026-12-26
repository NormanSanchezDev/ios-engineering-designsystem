//
//  DSLabelTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

import SwiftUI
import Testing
@testable import ios_engineering_designsystem

@Suite("Label")
struct DSLabelTests {

    @Test("Given no symbol, when resolving it, then each type has its own")
    func symbolPerType() {
        let symbols = DSLabelType.allCases.map { DSLabelModel("Text", type: $0).symbol }

        #expect(Set(symbols).count == DSLabelType.allCases.count)
    }

    @Test("Given a custom symbol, when resolving it, then it replaces the type symbol")
    func customSymbol() {
        let model = DSLabelModel(
            "Text",
            iconSystemName: "bolt",
            type: .info
        )

        #expect(model.symbol == "bolt")
    }

    @Test("Given each type, when resolving colors, then text and fill follow the type")
    func colorsPerType() {
        let colors = DSTheme().colors

        #expect(DSLabelType.success.color(in: colors) == colors.success)
        #expect(DSLabelType.success.fill(in: colors) == colors.successContainer)
        #expect(DSLabelType.info.color(in: colors) == colors.info)
        #expect(DSLabelType.info.fill(in: colors) == colors.infoContainer)
    }

    @Test("Given a label, when showing its background, then the copy has it and the original does not")
    @MainActor
    func background() {
        let label = DSLabel(model: DSLabelModel("Text"))

        #expect(label.showBackground().showsBackground)
        #expect(!label.showsBackground)
    }
}
