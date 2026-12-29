//
//  DSFontTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI
import Testing
@testable import ios_engineering_designsystem

@Suite("Font family")
struct DSFontTests {

    @Test("Given only a regular face, when reading the weights, then all use it")
    func regularFallback() {
        let font = DSFont(regular: "Regular")

        let faces = [font.semibold, font.bold]

        #expect(faces == ["Regular", "Regular"])
    }

    @Test("Given no semibold face, when reading it, then the bold face is used")
    func boldFallback() {
        let font = DSFont(regular: "Regular", bold: "Bold")

        let face = font.semibold

        #expect(face == "Bold")
    }

    @Test("Given a custom family, when building the typography, then each style uses its face")
    func customTypography() {
        let font = DSFont(regular: "Regular", semibold: "SemiBold", bold: "Bold")

        let typography = DSTypography(font: font)

        #expect(typography.title == .custom("SemiBold", size: 17, relativeTo: .headline))
        #expect(typography.body == .custom("Regular", size: 17, relativeTo: .body))
        #expect(typography.heading == .custom("Bold", size: 28, relativeTo: .title))
    }

    @Test("Given the system family, when building the typography, then it keeps the defaults")
    func systemTypography() {
        let typography = DSTypography(font: .system)

        #expect(typography.body == DSTypography().body)
        #expect(typography.heading == DSTypography().heading)
    }
}
