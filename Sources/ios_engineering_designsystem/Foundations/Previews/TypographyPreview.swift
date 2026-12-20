//
//  TypographyPreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

#if DEBUG

internal struct TypographyPreview: View {

    @Environment(\.dsTheme) private var theme

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DSSpacing.spacing16) {
                sample("Title", font: theme.typography.title)
                sample("Body", font: theme.typography.body)
                sample("Label", font: theme.typography.label)
                sample("Caption", font: theme.typography.caption)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(DSSpacing.spacing16)
        }
    }

    private func sample(_ name: String, font: Font) -> some View {
        Text(verbatim: "\(name): the quick brown fox")
            .font(font)
            .foregroundStyle(theme.colors.textPrimary)
    }
}

#Preview("Typography · Light") {
    TypographyPreview()
        .preferredColorScheme(.light)
}

#Preview("Typography · Dark · Accessibility size") {
    TypographyPreview()
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}

#endif
