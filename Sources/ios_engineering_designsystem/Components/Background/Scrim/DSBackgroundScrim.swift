//
//  DSBackgroundScrim.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// A black layer that keeps text legible over an image or a video.
struct DSBackgroundScrim: View {

    let opacity: Double
    let edge: DSScrimEdge

    var body: some View {
        content
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }

    @ViewBuilder
    private var content: some View {
        switch edge {
        case .top:
            fade(from: .top, to: .bottom)
        case .bottom:
            fade(from: .bottom, to: .top)
        case .all:
            DSOpacity.mediaScrimColor.opacity(opacity)
        }
    }

    private func fade(from dark: UnitPoint, to clear: UnitPoint) -> some View {
        LinearGradient(
            colors: [
                DSOpacity.mediaScrimColor.opacity(opacity),
                DSOpacity.mediaScrimColor.opacity(0)
            ],
            startPoint: dark,
            endPoint: clear
        )
    }
}

#if DEBUG

#Preview("DSBackgroundScrim · Edges and strength") {
    @Previewable @State var opacity = DSOpacity.mediaScrim
    DSPreviewCanvas {
        Slider(value: $opacity, in: 0...1)
        ForEach([DSScrimEdge.top, .bottom, .all], id: \.self) { edge in
            DSOpacity.mediaScrimContent
                .frame(height: DSSpacing.spacing80)
                .overlay {
                    DSBackgroundScrim(opacity: opacity, edge: edge)
                }
        }
    }
}

#endif
