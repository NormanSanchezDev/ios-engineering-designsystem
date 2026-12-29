//
//  ProviderBrandPreview.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

#if DEBUG

internal struct ProviderBrandPreview: View {

    @Environment(\.dsTheme) private var theme

    private let providers: [(String, DSProvider)] = [
        ("Apple", .apple),
        ("Google", .google),
        ("Facebook", .facebook),
        ("LinkedIn", .linkedin)
    ]

    private let styles: [(String, DSProviderStyle)] = [
        ("Light", .light),
        ("Neutral", .neutral),
        ("Dark", .dark)
    ]

    var body: some View {
        DSPreviewCanvas {
            ForEach(providers, id: \.0) { name, provider in
                VStack(alignment: .leading, spacing: DSSpacing.spacing8) {
                    Text(verbatim: name)
                        .font(theme.typography.title)
                        .foregroundStyle(theme.colors.textPrimary)
                    ForEach(styles, id: \.0) { styleName, style in
                        swatch(
                            styleName,
                            provider: provider,
                            style: style
                        )
                    }
                }
            }
            metric("Height", DSProviderBrand.height)
            metric("Minimum width", DSProviderBrand.minimumWidth)
            metric("Corner radius", DSProviderBrand.cornerRadius)
            metric("Logo side", DSProviderBrand.logoSide)
            metric("Horizontal padding", DSProviderBrand.horizontalPadding)
            metric("Logo spacing", DSProviderBrand.logoSpacing)
            metric("Stroke width", DSProviderBrand.strokeWidth)
        }
    }

    private func swatch(
        _ name: String,
        provider: DSProvider,
        style: DSProviderStyle
    ) -> some View {
        let palette = DSProviderBrand.palette(
            provider: provider,
            style: style,
            scheme: .light
        )
        return HStack(spacing: DSSpacing.spacing12) {
            RoundedRectangle(cornerRadius: DSRadius.radius12)
                .fill(palette.fill)
                .frame(width: DSSpacing.spacing80, height: DSSpacing.spacing32)
                .overlay {
                    RoundedRectangle(cornerRadius: DSRadius.radius12)
                        .strokeBorder(palette.stroke ?? theme.colors.separator)
                }
            Text(verbatim: name)
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
        }
    }

    private func metric(_ name: String, _ value: CGFloat) -> some View {
        HStack {
            Text(verbatim: name)
                .font(theme.typography.body)
                .foregroundStyle(theme.colors.textPrimary)
            Spacer()
            Text(verbatim: "\(Int(value)) pt")
                .font(theme.typography.caption)
                .foregroundStyle(theme.colors.textSecondary)
        }
    }
}

#Preview("Provider brand · Light") {
    ProviderBrandPreview()
        .dsTheme(DSTheme())
        .preferredColorScheme(.light)
}

#Preview("Provider brand · Dark") {
    ProviderBrandPreview()
        .dsTheme(DSTheme())
        .preferredColorScheme(.dark)
}

#endif
