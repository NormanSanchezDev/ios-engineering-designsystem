//
//  RadiusPreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

#if DEBUG

internal struct RadiusPreview: View {

    @Environment(\.dsTheme) private var theme

    var body: some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing8) {
            Text(verbatim: "radius12: \(Int(DSRadius.radius12)) pt")
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
            RoundedRectangle(cornerRadius: DSRadius.radius12)
                .fill(theme.colors.primary)
                .frame(width: DSSpacing.spacing100, height: DSSpacing.spacing80)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(DSSpacing.spacing16)
    }
}

#Preview("Radius") {
    RadiusPreview()
}

#endif
