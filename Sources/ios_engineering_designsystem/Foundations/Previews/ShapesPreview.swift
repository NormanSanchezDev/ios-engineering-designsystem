//
//  ShapesPreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

#if DEBUG

internal struct ShapesPreview: View {

    @Environment(\.dsTheme) private var theme

    var body: some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing16) {
            sample("squareRatio", ratio: DSShapes.squareRatio)
            sample("bannerRatio", ratio: DSShapes.bannerRatio)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(DSSpacing.spacing16)
    }

    private func sample(_ name: String, ratio: CGFloat) -> some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing4) {
            Text(verbatim: "\(name), border \(Int(DSShapes.borderWidth)) pt")
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
            Rectangle()
                .strokeBorder(theme.colors.primary, lineWidth: DSShapes.borderWidth)
                .aspectRatio(ratio, contentMode: .fit)
                .frame(height: DSSpacing.spacing80)
        }
    }
}

#Preview("Shapes") {
    ShapesPreview()
}

#endif
