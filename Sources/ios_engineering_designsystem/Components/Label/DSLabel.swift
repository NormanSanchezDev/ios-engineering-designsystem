//
//  DSLabel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

import SwiftUI

/// A short status message with a symbol, colored by its meaning.
///
/// ## Overview
///
/// Use `DSLabel` for an inline notice such as an error, a warning or a confirmation. Call
/// ``showBackground()`` to place it on the tinted surface of its type.
///
/// ```swift
/// DSLabel(model: DSLabelModel("Your card expires soon.", type: .warning))
///     .showBackground()
/// ```
///
/// ## Accessibility
///
/// The symbol is decorative and each type has its own, so color is not the only signal. Write
/// a text that makes sense without the color. The text follows Dynamic Type and wraps.
///
/// ## Platforms
///
/// Available on every supported platform. It is content, so it does not use Liquid Glass.
public struct DSLabel: View {

    @Environment(\.dsTheme) private var theme

    var showsBackground = false

    private let model: DSLabelModel

    /// Creates a status label.
    ///
    /// - Parameter model: The text, symbol and meaning.
    public init(model: DSLabelModel) {
        self.model = model
    }

    public var body: some View {
        if showsBackground {
            label
                .padding(DSSpacing.spacing16)
                .background(
                    model.type.fill(in: theme.colors),
                    in: .rect(cornerRadius: DSRadius.radius12)
                )
        } else {
            label
        }
    }

    private var label: some View {
        Label {
            Text(model.text)
        } icon: {
            Image(systemName: model.symbol)
                .accessibilityHidden(true)
        }
        .font(theme.typography.caption)
        .foregroundStyle(model.type.color(in: theme.colors))
    }
}

#if DEBUG

#Preview("DSLabel · Types") {
    @Previewable @State var showsBackground = true
    DSPreviewCanvas {
        Toggle("Background", isOn: $showsBackground)
        ForEach(DSLabelType.allCases, id: \.self) { type in
            let label = DSLabel(model: DSLabelModel("Something happened.", type: type))
            if showsBackground {
                label.showBackground()
            } else {
                label
            }
        }
        DSLabel(
            model: DSLabelModel(
                "A custom symbol.",
                iconSystemName: "bolt",
                type: .info
            )
        )
    }
}

#Preview("DSLabel · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSLabel(
            model: DSLabelModel(
                "A long message that has to wrap onto several lines.",
                type: .warning
            )
        )
        .showBackground()
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#endif
