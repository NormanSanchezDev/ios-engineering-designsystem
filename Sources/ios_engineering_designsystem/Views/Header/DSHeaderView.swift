//
//  DSHeaderView.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// A screen header with a title and a subtitle.
///
/// ## Overview
///
/// Use `DSHeaderView` at the top of a screen, or pass its model to ``DSChildrenView``.
///
/// ```swift
/// DSHeaderView(
///     model: DSHeaderModel(
///         title: "Profile",
///         subtitle: "Your account"
///     )
/// )
/// ```
///
/// The title is fixed text by default. Pass a ``DSHeaderTitle/animated(texts:type:interval:)``
/// title to rotate through several strings with a ``DSAnimatedTextType``.
///
/// ```swift
/// DSHeaderView(
///     model: DSHeaderModel(
///         title: .animated(
///             texts: [
///                 "Welcome",
///                 "Bienvenido"
///             ],
///             type: .flip
///         ),
///         subtitle: "Your account"
///     )
/// )
/// ```
///
/// ## Types
///
/// ``DSHeaderType/primary``, the default, draws the display styles of a landing screen.
/// ``DSHeaderType/secondary`` draws a screen heading with a headline subtitle.
///
/// ## Accessibility
///
/// VoiceOver reads both lines as headings, and both wrap at accessibility text sizes.
/// With Reduce Motion enabled an animated title only fades.
///
/// ## Platforms
///
/// Behaves the same on iOS and macOS.
public struct DSHeaderView: View {

    @Environment(\.dsTheme) private var theme

    private let model: DSHeaderModel

    /// Creates a header.
    ///
    /// - Parameter model: The title and subtitle.
    public init(model: DSHeaderModel) {
        self.model = model
    }

    public var body: some View {
        VStack(alignment: .leading) {
            title
                .foregroundStyle(model.titleColor ?? theme.colors.textPrimary)
            subtitle
                .foregroundStyle(model.subtitleColor ?? theme.colors.textSecondary)
        }
    }

    private var titleType: DSTextType {
        switch model.type {
        case .primary:
            .displayLarge
        case .secondary:
            .title
        }
    }

    private var subtitleType: DSTextType {
        switch model.type {
        case .primary:
            .displaySmall
        case .secondary:
            .headline
        }
    }

    private var subtitle: some View {
        DSText(model: DSTextModel(
                text: model.subtitle,
                textType: subtitleType
            )
        )
    }

    @ViewBuilder
    private var title: some View {
        switch model.title {
        case .text(let text):
            DSText(model: DSTextModel(
                    text: text,
                    textType: titleType
                )
            )
        case .animated(
            let texts,
            let type,
            let interval
        ):
            DSAnimatedText(
                model: DSAnimatedTextModel(
                    texts: texts,
                    textType: titleType,
                    type: type,
                    interval: interval
                )
            )
        }
    }
}

#if DEBUG

#Preview("Header") {
    DSPreviewCanvas {
        DSHeaderView(
            model: DSHeaderModel(
                title: "Title",
                subtitle: "A longer subtitle that wraps onto more than one line"
            )
        )
    }
}

#Preview("Header · Animated title") {
    @Previewable @State var type = DSAnimatedTextType.flip

    DSPreviewCanvas {
        DSHeaderView(
            model: DSHeaderModel(
                title: .animated(
                    texts: [
                        "Welcome",
                        "Bienvenido",
                        "Bienvenue"
                    ],
                    type: type,
                    interval: .seconds(2)
                ),
                subtitle: "Your account"
            )
        )
        Picker("Type", selection: $type) {
            ForEach(DSAnimatedTextType.allCases, id: \.self) { type in
                Text(verbatim: "\(type)")
                    .tag(type)
            }
        }
    }
}

#Preview("Header · Animated · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSHeaderView(
            model: DSHeaderModel(
                title: .animated(
                    texts: [
                        "A long welcome title",
                        "Another long title"
                    ],
                    interval: .seconds(2)
                ),
                subtitle: "Subtitle"
            )
        )
    }
    .dynamicTypeSize(.accessibility3)
    .preferredColorScheme(.dark)
}

#Preview("Header · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSHeaderView(
            model: DSHeaderModel(
                title: "Title",
                subtitle: "Subtitle"
            )
        )
    }
    .dynamicTypeSize(.accessibility3)
    .preferredColorScheme(.dark)
}

#endif
