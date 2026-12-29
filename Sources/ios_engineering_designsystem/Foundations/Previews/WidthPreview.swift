//
//  WidthPreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

#if DEBUG

internal struct WidthPreview: View {

    @Environment(\.dsTheme) private var theme

    var body: some View {
        DSPreviewCanvas {
            Text(verbatim: "popover: \(Int(DSWidth.popover)) pt")
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
            theme.colors.primary
                .frame(width: DSWidth.popover, height: DSSpacing.spacing16)
            Text(verbatim: "dialog: \(Int(DSWidth.dialog)) pt")
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
            theme.colors.primary
                .frame(width: DSWidth.dialog, height: DSSpacing.spacing16)
            Text(verbatim: "sheet: \(Int(DSWidth.sheet)) pt")
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
            theme.colors.primary
                .frame(width: DSWidth.sheet, height: DSSpacing.spacing16)
        }
    }
}

#Preview("Width") {
    WidthPreview()
}

#endif
