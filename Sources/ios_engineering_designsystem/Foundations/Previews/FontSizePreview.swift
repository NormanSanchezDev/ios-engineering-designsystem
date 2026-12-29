//
//  FontSizePreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

#if DEBUG

internal struct FontSizePreview: View {

    @Environment(\.dsTheme) private var theme

    private let sizes: [(String, CGFloat)] = [
        ("title", DSFontSize.title),
        ("title2", DSFontSize.title2),
        ("title3", DSFontSize.title3),
        ("headline", DSFontSize.headline),
        ("body", DSFontSize.body),
        ("subheadline", DSFontSize.subheadline),
        ("footnote", DSFontSize.footnote),
        ("caption", DSFontSize.caption),
        ("caption2", DSFontSize.caption2)
    ]

    var body: some View {
        DSPreviewCanvas {
            ForEach(sizes, id: \.0) { size in
                Text(verbatim: "\(size.0): \(Int(size.1)) pt")
                    .font(theme.typography.caption)
                    .foregroundStyle(theme.colors.textSecondary)
                theme.colors.primary
                    .frame(width: DSSpacing.spacing48, height: size.1)
            }
        }
    }
}

#Preview("Font size") {
    FontSizePreview()
}

#endif
