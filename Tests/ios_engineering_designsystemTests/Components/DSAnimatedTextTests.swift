//
//  DSAnimatedTextTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 21/12/26.
//

import SwiftUI
import Testing
@testable import ios_engineering_designsystem

@Suite("Animated text")
struct DSAnimatedTextTests {

    private func model(count: Int) -> DSAnimatedTextModel {
        DSAnimatedTextModel(
            texts: (0..<count).map { LocalizedStringResource(stringLiteral: "Text \($0)") },
            textType: .body
        )
    }

    @Test("Given several texts, when asking for the next index, then it wraps to the first")
    func wrapsForward() {
        let model = model(count: 3)

        #expect(model.index(after: 0) == 1)
        #expect(model.index(after: 2) == 0)
    }

    @Test("Given an index out of range, when resolving it, then it wraps into range")
    func resolvesOutOfRange() {
        let model = model(count: 3)

        #expect(model.resolvedIndex(4) == 1)
        #expect(model.resolvedIndex(-1) == 2)
    }

    @Test("Given no texts, when resolving an index, then it is zero")
    func emptyTexts() {
        let model = model(count: 0)

        #expect(model.resolvedIndex(5) == 0)
        #expect(model.index(after: 0) == 0)
    }

    @Test("Given one text, when checking cycling, then it does not cycle")
    func singleTextDoesNotCycle() {
        #expect(!model(count: 1).cycles)
        #expect(model(count: 2).cycles)
    }

    @Test("Given no arguments, when creating a model, then it flips at the default interval")
    func defaults() {
        let model = model(count: 2)

        #expect(model.type == .flip)
        #expect(model.interval == DSAnimation.textInterval)
    }

    @Test("Given an interval of zero, when checking cycling, then it does not cycle")
    func zeroIntervalDoesNotCycle() {
        let model = DSAnimatedTextModel(
            texts: [
                "a",
                "b"
            ],
            textType: .body,
            interval: .zero
        )

        #expect(!model.cycles)
    }
}
