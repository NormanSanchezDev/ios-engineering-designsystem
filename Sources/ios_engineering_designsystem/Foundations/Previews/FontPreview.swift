//
//  FontPreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

#if DEBUG

internal struct FontPreview: View {

    private let families: [(String, DSFont)] = [
        ("system", .system),
        (
            "Georgia",
            DSFont(
                regular: "Georgia",
                bold: "Georgia-Bold"
            )
        )
    ]

    var body: some View {
        DSPreviewCanvas {
            ForEach(families, id: \.0) { family in
                sample(family.0, typography: DSTypography(font: family.1))
            }
        }
    }

    private func sample(_ name: String, typography: DSTypography) -> some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing4) {
            Text(verbatim: "\(name) heading")
                .font(typography.heading)
            Text(verbatim: "\(name) title")
                .font(typography.title)
            Text(verbatim: "\(name) body: the quick brown fox")
                .font(typography.body)
            Text(verbatim: "\(name) caption")
                .font(typography.caption)
        }
    }
}

#Preview("Font · Light") {
    FontPreview()
}

#Preview("Font · Dark · Accessibility size") {
    FontPreview()
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}

#endif
