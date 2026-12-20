//
//  View+DSGlassSurface.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

extension View {

    /// Places a control on the platform's interactive glass material.
    ///
    /// - Parameter tint: Semantic color of a prominent control, or `nil` for clear glass.
    @ViewBuilder
    func dsGlassSurface(tint: Color?) -> some View {
        #if os(visionOS)
        if let tint {
            background(tint, in: .capsule)
                .hoverEffect()
        } else {
            glassBackgroundEffect(in: .capsule)
                .hoverEffect()
        }
        #else
        glassEffect(.regular.tint(tint).interactive(), in: .capsule)
        #endif
    }
}
