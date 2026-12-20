//
//  DSText.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// A text with a semantic style taken from the theme.
///
/// ## Overview
///
/// Use `DSText` for titles and running text, so their fonts follow ``DSTheme``.
/// The style is chosen with a ``DSTextType``, and each type reads one font of ``DSTypography``.
/// The color is inherited, so `foregroundStyle(_:)` applies as it does to `Text`.
///
/// ```swift
/// DSText(model: DSTextModel(text: "Monthly report", textType: .title))
/// DSText(model: DSTextModel(text: "Sales grew this month.", textType: .body))
/// ```
///
/// ## Accessibility
///
/// The text follows Dynamic Type and wraps. The title types have the header trait.
///
/// ## Platforms
///
/// Available on every supported platform. Text is content, so it does not use Liquid Glass.
public struct DSText: View {

    @Environment(\.dsTheme) private var theme

    private let model: DSTextModel

    /// Creates a text.
    ///
    /// - Parameter model: The string and its semantic style.
    public init(model: DSTextModel) {
        self.model = model
    }

    public var body: some View {
        Text(model.text)
            .font(model.textType.font(in: theme.typography))
            .accessibilityAddTraits(model.textType.isHeader ? .isHeader : [])
    }
}

#if DEBUG

#Preview("DSText · Types") {
    DSPreviewCanvas {
        DSText(model: DSTextModel(text: "Title", textType: .title))
        DSText(model: DSTextModel(text: "Title 2", textType: .title2))
        DSText(model: DSTextModel(text: "Title 3", textType: .title3))
        DSText(model: DSTextModel(text: "Body", textType: .body))
        DSText(model: DSTextModel(text: "Caption", textType: .caption))
        DSText(model: DSTextModel(text: "Footnote", textType: .footnote))
        DSText(model: DSTextModel(text: "Overline", textType: .overline))
    }
}

#Preview("DSText · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSText(model: DSTextModel(text: "A long title that has to wrap onto several lines", textType: .title))
        DSText(model: DSTextModel(text: "Running text that also wraps.", textType: .body))
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#endif
