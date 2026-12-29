//
//  DSButtonSizingTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 21/12/26.
//

import SwiftUI
import Testing
@testable import ios_engineering_designsystem

@MainActor
@Suite("Button sizing")
struct DSButtonSizingTests {

    private let proposedWidth: CGFloat = 300

    @Test("Given flexible sizing, when laying out a button, then it fills the proposed width")
    func flexible() throws {
        let width = try width(sizing: .flexible)

        #expect(width == proposedWidth)
    }

    @Test("Given fitted sizing, when laying out a button, then it hugs its label")
    func fitted() throws {
        let width = try width(sizing: .fitted)

        #expect(width < proposedWidth)
    }

    private func width(sizing: ButtonSizing) throws -> CGFloat {
        let renderer = ImageRenderer(
            content: DSButton(
                model: DSButtonModel(title: "Go"),
                action: {}
            )
            .buttonSizing(sizing)
        )
        renderer.proposedSize = ProposedViewSize(width: proposedWidth, height: nil)
        renderer.scale = 1
        let image = try #require(renderer.cgImage)
        return CGFloat(image.width)
    }
}
