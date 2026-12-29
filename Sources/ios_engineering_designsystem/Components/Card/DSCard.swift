//
//  DSCard.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// A surface that groups a title, related content and an optional action.
///
/// ## Overview
///
/// Use `DSCard` to group information about one subject. Pass `action` to make the whole card
/// tappable; without it the card is a plain container. Do not put other controls inside a
/// tappable card.
///
/// ```swift
/// DSCard(
///     model: DSCardModel(
///         title: "Monthly report",
///         subtitle: "Updated today",
///         leadingIcon: "chart.bar",
///         trailingIcon: "chevron.forward"
///     ),
///     action: openReport
/// ) {
///     Text("Sales grew this month.")
/// }
/// ```
///
/// ## Accessibility
///
/// The title has the header trait. A tappable card is read as one button and scales while pressed,
/// except with Reduce Motion.
/// Icons and the background image are decorative. Texts follow Dynamic Type and wrap.
///
/// ## Platforms
///
/// Available on every supported platform. A tappable card highlights under the gaze on visionOS.
/// Cards are content, so they do not use Liquid Glass.
public struct DSCard<Content: View>: View {

    @Environment(\.dsTheme) private var theme

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let model: DSCardModel
    private let action: (() -> Void)?
    private let content: Content

    /// Creates a card.
    ///
    /// - Parameters:
    ///   - model: The texts, icons, background and variant.
    ///   - action: Performed when the card is tapped. `nil` makes the card not tappable.
    ///   - content: The views shown below the header.
    public init(
        model: DSCardModel,
        action: (() -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) {
        self.model = model
        self.action = action
        self.content = content()
    }

    public var body: some View {
        if let action {
            tappable(action)
        } else {
            surface
        }
    }

    private func tappable(_ action: @escaping () -> Void) -> some View {
        Button(action: action) {
            surface
                .contentShape(shape)
        }
        .buttonStyle(DSCardButtonStyle())
        #if os(visionOS)
        .hoverEffect()
        #endif
    }

    private var surface: some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing12) {
            header
            content
        }
        .font(theme.typography.body)
        .foregroundStyle(theme.colors.textPrimary)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(DSSpacing.spacing16)
        .background {
            backdrop
        }
        .overlay {
            if model.type == .outlined {
                shape.strokeBorder(theme.colors.separator, lineWidth: DSShapes.borderWidth)
            }
        }
    }

    private var header: some View {
        HStack(alignment: .top, spacing: DSSpacing.spacing12) {
            icon(model.leadingIcon, color: theme.colors.primary)
            VStack(alignment: .leading, spacing: DSSpacing.spacing4) {
                Text(model.title)
                    .font(theme.typography.title)
                    .accessibilityAddTraits(.isHeader)
                if let subtitle = model.subtitle {
                    Text(subtitle)
                        .font(theme.typography.caption)
                        .foregroundStyle(theme.colors.textSecondary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            icon(model.trailingIcon, color: theme.colors.textSecondary)
        }
        .multilineTextAlignment(.leading)
    }

    private var backdrop: some View {
        shape
            .fill(fill)
            .overlay {
                backgroundImage
                    .allowsHitTesting(false)
            }
            .clipShape(shape)
    }

    @ViewBuilder
    private var backgroundImage: some View {
        switch model.background {
        case .image(let image):
            scrimmed(image)
        case .url(let url):
            AsyncImage(url: url, transaction: transaction) { phase in
                if let image = phase.image {
                    scrimmed(image)
                }
            }
        case nil:
            EmptyView()
        }
    }

    private var transaction: Transaction {
        Transaction(animation: reduceMotion ? nil : DSAnimation.standard)
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: DSRadius.radius12)
    }

    private var fill: Color {
        model.type == .filled ? theme.colors.surfaceVariant : theme.colors.surface
    }

    @ViewBuilder
    private func icon(_ name: String?, color: Color) -> some View {
        if let name {
            Image(systemName: name)
                .font(theme.typography.title)
                .foregroundStyle(color)
                .accessibilityHidden(true)
        }
    }

    private func scrimmed(_ image: Image) -> some View {
        image
            .resizable()
            .scaledToFill()
            .overlay {
                fill.opacity(DSOpacity.scrim)
            }
            .accessibilityHidden(true)
    }
}

#if DEBUG

#Preview("DSCard · Interactive") {
    @Previewable @State var taps = 0
    DSPreviewCanvas {
        DSCard(
            model: DSCardModel(
                title: "Tappable card",
                subtitle: "Tapped \(taps) times",
                leadingIcon: "hand.tap",
                trailingIcon: "chevron.forward"
            ),
            action: { taps += 1 }
        ) {
            Text("Tap anywhere on the card.")
        }
        DSCard(
            model: DSCardModel(
                title: "Static card",
                subtitle: "No action",
                type: .filled
            )
        ) {
            Text("Tapping this one does nothing.")
        }
        DSCard(
            model: DSCardModel(
                title: "Remote background",
                leadingIcon: "photo",
                background: URL(string: "https://picsum.photos/600/300").map { .url($0) }
            )
        ) {
            Text("The text stays readable over the image.")
        }
        DSCard(
            model: DSCardModel(
                title: "Local background",
                trailingIcon: "star.fill",
                background: .image(Image(systemName: "mountain.2.fill"))
            )
        ) {
            Text("Any SwiftUI image works.")
        }
    }
}

#Preview("DSCard · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSCard(
            model: DSCardModel(
                title: "A long title that has to wrap onto several lines",
                subtitle: "With a subtitle",
                leadingIcon: "doc.text",
                trailingIcon: "chevron.forward"
            ),
            action: {}
        ) {
            Text("Related content goes here.")
        }
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#endif
