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
/// ## HTML
///
/// A string with markup is rendered as styled text. The markup is read after the string is
/// localized, so translations can carry it too.
///
/// | Tag | Result |
/// |---|---|
/// | `<b>`, `<strong>` | Bold |
/// | `<i>`, `<em>` | Italic |
/// | `<a href="…">` | A tappable link drawn with ``DSColors/link`` |
/// | `<br>` | A line break |
///
/// Nothing is underlined, links included. Any other tag, `<u>` among them, is ignored and its
/// content is kept. Only `http`, `https`, `mailto` and `tel` links are kept; others show as plain text.
///
/// ```swift
/// DSText(
///     model: DSTextModel(
///         text: "<b>Hola</b> lee los <a href=\"https://example.com/terms\">términos</a>",
///         textType: .body
///     )
/// )
/// ```
///
/// ## Accessibility
///
/// The text follows Dynamic Type and wraps. The title types have the header trait.
/// Links are exposed to VoiceOver in the links rotor. Because links are not underlined,
/// write link text that makes sense on its own and does not rely on color.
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
        content
            .foregroundStyle(model.color.map(AnyShapeStyle.init) ?? AnyShapeStyle(.foreground))
            .font(model.textType.font(in: theme.typography))
            .tint(theme.colors.link)
            .accessibilityAddTraits(model.textType.isHeader ? .isHeader : [])
    }

    private var content: Text {
        let string = String(localized: model.text)
        guard DSHTMLParser.containsMarkup(string) else {
            return Text(model.text)
        }
        return Text(DSHTMLParser(linkColor: theme.colors.link).parse(string))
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

#Preview("DSText · HTML") {
    DSPreviewCanvas {
        DSText(
            model: DSTextModel(
                text: "<b>Hola</b> <i>mundo</i>, lee los <a href=\"https://example.com/terms\">términos</a>.",
                textType: .body
            )
        )
        DSText(
            model: DSTextModel(
                text: "<strong>Línea uno</strong><br>Línea dos con <u>sin subrayado</u> y &amp; símbolos",
                textType: .caption
            )
        )
    }
}

#Preview("DSText · HTML · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSText(
            model: DSTextModel(
                text: "<b>Hola</b> acepta los <a href=\"https://example.com/terms\">términos y condiciones</a>",
                textType: .body
            )
        )
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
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
