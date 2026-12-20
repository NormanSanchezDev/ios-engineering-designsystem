//
//  DSChildrenView.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// A vertically scrolling screen container with an optional common header.
///
/// ## Overview
///
/// Use `DSChildrenView` for child screens that share the same header and spacing.
///
/// ```swift
/// DSChildrenView(
///     commonHeader: DSCommonHeaderModel(
///         title: "Profile",
///         subtitle: "Your account"
///     )
/// ) {
///     DSText(model: DSTextModel(text: "Details", textType: .body))
/// }
/// ```
///
/// ## Accessibility
///
/// The content scrolls, so it stays reachable at accessibility text sizes.
///
/// ## Platforms
///
/// Behaves the same on iOS and macOS.
public struct DSChildrenView<Content: View>: View {

    private let commonHeader: DSCommonHeaderModel?
    private let content: Content

    /// Creates a scrolling container.
    ///
    /// - Parameters:
    ///   - commonHeader: The header displayed above the content, if any.
    ///   - content: The views of the screen.
    public init(commonHeader: DSCommonHeaderModel? = nil, @ViewBuilder content: () -> Content) {
        self.commonHeader = commonHeader
        self.content = content()
    }

    public var body: some View {
        ScrollView(.vertical) {
            VStack(alignment: .leading, spacing: DSSpacing.spacing16) {
                if let commonHeader {
                    DSCommonHeader(model: commonHeader)
                }

                content
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.top, DSSpacing.spacing16)
    }
}

#if DEBUG

#Preview("Children view · Header") {
    DSPreviewCanvas {
        DSChildrenView(
            commonHeader: DSCommonHeaderModel(
                title: "Title",
                subtitle: "Subtitle"
            )
        ) {
            Text(verbatim: LoremGenerator().generate(numberOfWords: 49))
        }
        .frame(height: DSHeight.carousel)
    }
}

#Preview("Children view · No header · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSChildrenView {
            Text(verbatim: LoremGenerator().generate(numberOfWords: 49))
        }
        .frame(height: DSHeight.carousel)
    }
    .dynamicTypeSize(.accessibility3)
    .preferredColorScheme(.dark)
}

#endif
