//
//  HeightPreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

#if DEBUG

internal struct HeightPreview: View {

    @Environment(\.dsTheme) private var theme

    private let tokens: [(String, CGFloat)] = [
        ("minimumTarget", DSHeight.minimumTarget),
        ("avatar", DSHeight.avatar),
        ("height80", CGFloat(DSHeight.height80)),
        ("thumbnail", DSHeight.thumbnail),
        ("carousel", DSHeight.carousel)
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DSSpacing.spacing16) {
                ForEach(tokens, id: \.0) { token in
                    row(token.0, value: token.1)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(DSSpacing.spacing16)
        }
    }

    private func row(_ name: String, value: CGFloat) -> some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing4) {
            Text(verbatim: "\(name): \(Int(value)) pt")
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
            Rectangle()
                .fill(theme.colors.primary)
                .frame(width: DSSpacing.spacing48, height: value)
        }
    }
}

#Preview("Height") {
    HeightPreview()
}

#endif
