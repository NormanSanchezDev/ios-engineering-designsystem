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
/// ## Accessibility
///
/// VoiceOver reads both lines as headings, and both wrap at accessibility text sizes.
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
            DSText(model: DSTextModel(text: model.title, textType: .title))
            DSText(model: DSTextModel(text: model.subtitle, textType: .title2))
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
