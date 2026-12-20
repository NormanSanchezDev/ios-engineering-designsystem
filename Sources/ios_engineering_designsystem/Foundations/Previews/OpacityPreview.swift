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
            swatch("pressed", opacity: DSOpacity.pressed)
            swatch("disabled", opacity: DSOpacity.disabled)
        }
    }
}

#Preview("Opacity") {
    OpacityPreview()
}

#endif
