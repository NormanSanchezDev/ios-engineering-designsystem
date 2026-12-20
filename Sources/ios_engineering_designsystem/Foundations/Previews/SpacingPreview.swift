//
//  SpacingPreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

#if DEBUG

internal struct SpacingPreview: View {

    @Environment(\.dsTheme) private var theme

    private let tokens: [(String, CGFloat)] = [
        ("spacing1", DSSpacing.spacing1),
        ("spacing4", DSSpacing.spacing4),
        ("spacing8", DSSpacing.spacing8),
        ("spacing12", DSSpacing.spacing12),
        ("spacing16", DSSpacing.spacing16),
        ("spacing24", DSSpacing.spacing24),
        ("spacing32", DSSpacing.spacing32),
        ("spacing48", DSSpacing.spacing48),
        ("spacing80", DSSpacing.spacing80),
        ("spacing100", DSSpacing.spacing100)
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DSSpacing.spacing12) {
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
                .frame(width: value, height: DSSpacing.spacing8)
        }
    }
}

#Preview("Spacing") {
    SpacingPreview()
}

#endif
