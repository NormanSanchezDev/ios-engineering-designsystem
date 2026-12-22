//
//  DSCommonHeader.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// A screen header with a title and a subtitle.
///
/// ## Overview
///
/// Use `DSCommonHeader` at the top of a screen, or pass its model to ``DSChildrenView``.
///
/// ```swift
/// DSCommonHeader(
///     model: DSCommonHeaderModel(
///         title: "Profile",
///         subtitle: "Your account"
///     )
/// )
/// ```
///
/// The title is fixed text by default. Pass a ``DSCommonHeaderTitle/animated(texts:type:interval:)``
/// title to rotate through several strings with a ``DSAnimatedTextType``.
///
/// ```swift
/// DSCommonHeader(
///     model: DSCommonHeaderModel(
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
/// ## Accessibility
///
/// VoiceOver reads both lines as headings, and both wrap at accessibility text sizes.
/// With Reduce Motion enabled an animated title only fades.
///
/// ## Platforms
///
/// Behaves the same on iOS and macOS.
public struct DSCommonHeader: View {

    private let model: DSCommonHeaderModel

    /// Creates a header.
    ///
    /// - Parameter model: The title and subtitle.
    public init(model: DSCommonHeaderModel) {
        self.model = model
    }

    public var body: some View {
        VStack(alignment: .leading) {
            title
            DSText(model: DSTextModel(
                    text: model.subtitle,
                    textType: .title2
                )
            )
        }
    }

    @ViewBuilder
    private var title: some View {
        switch model.title {
        case .text(let text):
            DSText(model: DSTextModel(
                    text: text,
                    textType: .title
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
                    textType: .title,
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
        DSCommonHeader(
            model: DSCommonHeaderModel(
                title: "Title",
                subtitle: "A longer subtitle that wraps onto more than one line"
            )
        )
    }
}

#Preview("Header · Animated title") {
    @Previewable @State var type = DSAnimatedTextType.flip

    DSPreviewCanvas {
        DSCommonHeader(
            model: DSCommonHeaderModel(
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
        DSCommonHeader(
            model: DSCommonHeaderModel(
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
        DSCommonHeader(
            model: DSCommonHeaderModel(
                title: "Title",
                subtitle: "Subtitle"
            )
        )
    }
    .dynamicTypeSize(.accessibility3)
    .preferredColorScheme(.dark)
}

#endif
