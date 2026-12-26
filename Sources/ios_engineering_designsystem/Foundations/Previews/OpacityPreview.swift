//
//  OpacityPreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

#if DEBUG

internal struct OpacityPreview: View {

    @Environment(\.dsTheme) private var theme

    private func swatch(_ name: String, opacity: Double) -> some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing4) {
            Text(verbatim: "\(name): \(Int(opacity * 100)) %")
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
            theme.colors.primary
                .opacity(opacity)
                .frame(height: DSSpacing.spacing48)
        }
    }

    var body: some View {
        DSPreviewCanvas {
            Text(verbatim: "scrim: \(Int(DSOpacity.scrim * 100)) %")
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
            theme.colors.primary
                .overlay {
                    theme.colors.surface
                        .opacity(DSOpacity.scrim)
                }
                .frame(height: DSSpacing.spacing80)
            DSOpacity.mediaScrimContent
                .frame(height: DSSpacing.spacing48)
                .overlay {
                    DSOpacity.mediaScrimColor
                        .opacity(DSOpacity.mediaScrim)
                }
            swatch("mediaScrim", opacity: DSOpacity.mediaScrim)
            swatch("darkness", opacity: DSOpacity.darkness)
            swatch("tintedSurface", opacity: DSOpacity.tintedSurface)
            swatch("pressed", opacity: DSOpacity.pressed)
            swatch("disabled", opacity: DSOpacity.disabled)
            swatch("ambientStartLight", opacity: DSOpacity.ambientStartLight)
            swatch("ambientStartDark", opacity: DSOpacity.ambientStartDark)
            swatch("ambientEndLight", opacity: DSOpacity.ambientEndLight)
            swatch("ambientEndDark", opacity: DSOpacity.ambientEndDark)
            swatch("primaryGlowLight", opacity: DSOpacity.primaryGlowLight)
            swatch("primaryGlowDark", opacity: DSOpacity.primaryGlowDark)
            swatch("accentGlowLight", opacity: DSOpacity.accentGlowLight)
            swatch("accentGlowDark", opacity: DSOpacity.accentGlowDark)
        }
    }
}

#Preview("Opacity") {
    OpacityPreview()
}

#endif
