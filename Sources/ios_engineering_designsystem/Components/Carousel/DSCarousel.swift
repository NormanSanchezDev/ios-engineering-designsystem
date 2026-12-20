//
//  DSCarousel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// A horizontal or vertical strip of scrollable content.
///
/// ## Overview
///
/// Pass any views: icon buttons, images, cards or your own. Each top level view is one item,
/// and items are created as they appear.
///
/// ```swift
/// DSCarousel(model: DSCarouselModel(itemSize: .prominent)) {
///     ForEach(reports) { report in
///         DSCard(model: DSCardModel(title: report.title)) {
///             Text(report.summary)
///         }
///     }
/// }
/// ```
///
/// A vertical carousel fills the height it is given, so constrain it inside another scroll view.
///
/// ## Accessibility
///
/// VoiceOver reads the items in order and scrolls to keep the focused one visible. Do not put
/// essential actions only in items that are off screen.
///
/// ## Platforms
///
/// Available on every supported platform. The content is not on Liquid Glass.
public struct DSCarousel<Content: View>: View {

    private let model: DSCarouselModel
    private let content: Content

    /// Creates a carousel.
    ///
    /// - Parameters:
    ///   - model: The direction, item size and scrolling behavior.
    ///   - content: The items.
    public init(model: DSCarouselModel = DSCarouselModel(), @ViewBuilder content: () -> Content) {
        self.model = model
        self.content = content()
    }

    public var body: some View {
        ScrollView(model.axis == .horizontal ? .horizontal : .vertical) {
            stack
                .scrollTargetLayout()
        }
        .scrollTargetBehavior(DSCarouselScrollBehavior(isEnabled: model.snapsToItems))
        .scrollIndicators(model.showsIndicators ? .visible : .hidden)
        .contentMargins(DSSpacing.spacing16, for: .scrollContent)
    }

    @ViewBuilder
    private var stack: some View {
        if model.axis == .horizontal {
            LazyHStack(spacing: DSSpacing.spacing12) {
                items
            }
        } else {
            LazyVStack(spacing: DSSpacing.spacing12) {
                items
            }
        }
    }

    private var items: some View {
        ForEach(subviews: content) { item in
            if let fraction = model.itemSize.fraction {
                item
                    .containerRelativeFrame(
                        model.axis == .horizontal ? .horizontal : .vertical,
                        count: fraction.count,
                        span: fraction.span,
                        spacing: DSSpacing.spacing12
                    )
            } else {
                item
            }
        }
    }
}

#if DEBUG

#Preview("DSCarousel · Interactive") {
    @Previewable @State var selection = "Nothing yet"
    @Previewable @State var snaps = true
    DSPreviewCanvas(showsBackdrop: true) {
        Text(verbatim: "Selected: \(selection)")
        Toggle("Snap to items", isOn: $snaps)
        DSCarousel(model: DSCarouselModel(snapsToItems: snaps)) {
            ForEach(1...12, id: \.self) { number in
                DSIconButton(
                    model: DSIconButtonModel(
                        systemImage: "\(number).circle",
                        accessibilityLabel: "Item \(number)"
                    )
                ) {
                    selection = "Icon \(number)"
                }
            }
        }
        DSCarousel(model: DSCarouselModel(itemSize: .prominent, snapsToItems: snaps)) {
            ForEach(1...5, id: \.self) { number in
                DSCard(model: DSCardModel(title: "Card \(number)"), action: { selection = "Card \(number)" }) {
                    Text("Tap to select.")
                }
            }
        }
        DSCarousel(
            model: DSCarouselModel(
                itemSize: .page,
                snapsToItems: snaps,
                showsIndicators: true
            )
        ) {
            ForEach(1...4, id: \.self) { number in
                DSImage(model: DSImageModel(url: URL(string: "https://picsum.photos/seed/\(number)/640/360")))
            }
        }
    }
}

#Preview("DSCarousel · Vertical") {
    DSPreviewCanvas {
        DSCarousel(model: DSCarouselModel(axis: .vertical)) {
            ForEach(1...10, id: \.self) { number in
                DSCard(model: DSCardModel(title: "Card \(number)", type: .filled)) {
                    Text("Scroll vertically.")
                }
            }
        }
        .frame(height: DSHeight.carousel)
    }
}

#Preview("DSCarousel · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSCarousel(model: DSCarouselModel(itemSize: .prominent)) {
            ForEach(1...3, id: \.self) { number in
                DSCard(model: DSCardModel(title: "A long card title \(number)")) {
                    Text("Content that wraps onto several lines.")
                }
            }
        }
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#endif
