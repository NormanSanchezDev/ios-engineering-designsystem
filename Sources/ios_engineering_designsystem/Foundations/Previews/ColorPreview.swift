//
//  ColorPreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

// MARK: - Previews
#if DEBUG
typealias ColorSection = [(String, Color)]

internal struct ColorPalettePreview: View {
    
    @Environment(\.dsTheme) private var theme
    
    var body: some View {
        content
            .frame(maxWidth: .infinity)
            .padding()
    }
    
    @ViewBuilder
    private var content: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DSSpacing.spacing24) {
                section(
                    "Brand",
                    colors: [
                        ("Primary", theme.colors.primary),
                        ("On Primary", theme.colors.onPrimary),
                        ("Secondary", theme.colors.secondary),
                        ("Accent", theme.colors.accent)
                    ]
                )

                section(
                    "Background & Surface",
                    colors: [
                        ("Background", theme.colors.background),
                        ("Surface", theme.colors.surface),
                        ("Surface Variant", theme.colors.surfaceVariant)
                    ]
                )

                section(
                    "Typography",
                    colors: [
                        ("Text Primary", theme.colors.textPrimary),
                        ("Text Secondary", theme.colors.textSecondary),
                        ("Text Tertiary", theme.colors.textTertiary)
                    ]
                )

                section(
                    "Borders",
                    colors: [
                        ("Border", theme.colors.border)
                    ]
                )

                section(
                    "Gradients",
                    colors: [
                        ("Gradient Start", theme.colors.gradientStart),
                        ("Gradient End", theme.colors.gradientEnd)
                    ]
                )

                section(
                    "Semantic",
                    colors: [
                        ("Success", theme.colors.success),
                        ("Warning", theme.colors.warning),
                        ("Error", theme.colors.error)
                    ]
                )
            }
            .padding()
        }
    }
    
    private func section(_ title: String,colors: ColorSection) -> some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing12) {
            Text(title)
                .font(theme.typography.title)
                .foregroundStyle(theme.colors.textPrimary)
            LazyVGrid(
                columns: [
                    GridItem(
                        .adaptive(
                            minimum: DSSpacing.spacing100
                        )
                    )
                ],
                spacing: DSSpacing.spacing16
            ) {
                ForEach(colors, id: \.0) { item in
                    swatch(item.0, color: item.1)
                }
            }
        }
    }
    
    private func swatch(_ name: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing8) {
            RoundedRectangle(cornerRadius: DSRadius.radious12)
                .fill(color)
                .frame(height: DSSpacing.spacing80)
                .overlay {
                    RoundedRectangle(cornerRadius: DSRadius.radious12)
                        .strokeBorder(
                            theme.colors.border,
                            lineWidth: DSSpacing.spacing1
                        )
                }
            
            Text(name)
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
        }
    }
}

#endif
