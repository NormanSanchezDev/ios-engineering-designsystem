//
//  View+DSGlassSurface.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

public extension View {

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

    /// Places content on a rounded, tinted card.
    ///
    /// - Parameter tint: The color of the card.
    /// - Returns: The content with padding over the card.
    func dsBackgroundCard(_ tint: Color) -> some View {
        self
            .padding()
            .background {
                RoundedRectangle(cornerRadius: DSRadius.radius12)
                    .fill(tint.opacity(DSOpacity.tintedSurface))
            }
    }
}
