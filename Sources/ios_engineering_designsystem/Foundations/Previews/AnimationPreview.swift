//
//  AnimationPreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

#if DEBUG

internal struct AnimationPreview: View {

    @Environment(\.dsTheme) private var theme

    @State private var isActive = false

    var body: some View {
        DSPreviewCanvas {
            sample(
                "press, scale \(DSAnimation.pressedScale)",
                animation: DSAnimation.press,
                scale: DSAnimation.pressedScale
            )
            sample(
                "standard, scale \(DSAnimation.pressedSurfaceScale)",
                animation: DSAnimation.standard,
                scale: DSAnimation.pressedSurfaceScale
            )
            sample(
                "ambient, scale \(DSAnimation.pressedScale)",
                animation: DSAnimation.ambient,
                scale: DSAnimation.pressedScale
            )
            sample(
                "textChange, scale \(DSAnimation.textScale)",
                animation: DSAnimation.textChange,
                scale: DSAnimation.textScale
            )
            Text(
                verbatim: "textInterval \(DSAnimation.textInterval), flipAngle \(DSAnimation.flipAngle), "
                    + "flipPerspective \(DSAnimation.flipPerspective), slideDistance \(DSAnimation.slideDistance), "
                    + "textBlurRadius \(DSAnimation.textBlurRadius)"
            )
            .font(theme.typography.caption)
            .foregroundStyle(theme.colors.textSecondary)
            Toggle("Play", isOn: $isActive)
        }
    }

    private func sample(
        _ name: String,
        animation: Animation,
        scale: CGFloat
    ) -> some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing4) {
            Text(verbatim: name)
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
            RoundedRectangle(cornerRadius: DSRadius.radius12)
                .fill(theme.colors.primary)
                .frame(height: DSSpacing.spacing48)
                .scaleEffect(isActive ? scale : 1)
                .animation(animation, value: isActive)
        }
    }
}

#Preview("Animation") {
    AnimationPreview()
}

#endif
