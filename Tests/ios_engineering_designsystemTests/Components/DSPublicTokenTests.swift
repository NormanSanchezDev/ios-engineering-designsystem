//
//  DSPublicTokenTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI
import Testing
import ios_engineering_designsystem

@Suite("Public tokens")
struct DSPublicTokenTests {

    @Test("Given an app importing the package, when reading its tokens, then they are reachable")
    func tokensArePublic() {
        let values: [CGFloat] = [
            DSOpacity.disabled,
            DSAnimation.pressedScale,
            DSShapes.borderWidth,
            DSFontSize.body
        ]

        let animation = DSAnimation.press
        let face = DSFont.system.regular

        #expect(values.allSatisfy { $0 > 0 })
        #expect(animation != DSAnimation.standard)
        #expect(face == nil)
    }
}
