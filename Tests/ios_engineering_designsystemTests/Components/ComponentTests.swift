//
//  ComponentTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI
import Testing
@testable import ios_engineering_designsystem

@Suite("Component variants")
struct ComponentTests {

    @Test("Given a button variant, when reading its role, then only destructive has one")
    func buttonRole() {
        let variants: [DSButtonType] = [
            .primary,
            .secondary,
            .tertiary,
            .destructive,
            .floating
        ]

        let withRole = variants.filter { $0.role != nil }

        #expect(withRole == [.destructive])
    }

    @Test(
        "Given a field variant, when configuring input, then only free text autocorrects",
        arguments: [DSFieldType.email, .password]
    )
    func autocorrection(type: DSFieldType) {
        let disabled = type.disablesAutocorrection

        #expect(disabled)
        #expect(!DSFieldType.text.disablesAutocorrection)
    }

    @Test("Given press feedback, when reading its scales, then a button shrinks more than a surface")
    func pressScale() {
        let button = DSAnimation.pressedScale

        let surface = DSAnimation.pressedSurfaceScale

        #expect(button < surface)
        #expect(surface < 1)
    }

    @Test("Given carousel item sizes, when reading their share, then only sized items take a fraction")
    func carouselFraction() {
        let prominent = DSCarouselItemSize.prominent.fraction

        let page = DSCarouselItemSize.page.fraction

        #expect(DSCarouselItemSize.intrinsic.fraction == nil)
        #expect(prominent?.span == 4 && prominent?.count == 5)
        #expect(page?.span == page?.count)
    }

    @Test("Given an avatar, when sizing it, then it is a circle")
    func avatarShape() {
        let type = DSImageType.avatar

        let radius = type.cornerRadius

        #expect(radius == type.width / 2)
        #expect(type.aspectRatio == DSShapes.squareRatio)
    }
}
