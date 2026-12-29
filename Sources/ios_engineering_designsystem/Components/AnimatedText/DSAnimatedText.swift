//
//  DSAnimatedText.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 21/12/26.
//

import SwiftUI

/// A text that changes from one string to the next with an animation.
///
/// ## Overview
///
/// Use `DSAnimatedText` for a headline or a tagline that rotates through several phrases.
/// The style of each string comes from a ``DSTextType``, so it follows ``DSTheme`` like ``DSText``.
/// The change between strings is chosen with a ``DSAnimatedTextType``: flip, fade, slide, blur or scale.
///
/// By default the component moves to the next string on its own, after the model's interval.
///
/// ```swift
/// DSAnimatedText(
///     model: DSAnimatedTextModel(
///         texts: [
///             "Fast delivery",
///             "Fresh food",
///             "Great prices"
///         ],
///         textType: .title,
///         type: .flip
///     )
/// )
/// ```
///
/// To decide yourself when the text changes, pass a binding with the index of the string to show.
/// The component then stops changing on its own.
///
/// ```swift
/// @State private var index = 0
///
/// DSAnimatedText(
///     model: model,
///     selection: $index
/// )
/// ```
///
/// ## Accessibility
///
/// VoiceOver reads the string on screen and is told the text updates. The text follows Dynamic Type
/// and wraps. With Reduce Motion enabled every change is a fade, with no turning or movement.
///
/// ## Platforms
///
/// Available on every supported platform. Text is content, so it does not use Liquid Glass.
public struct DSAnimatedText: View {

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var automaticIndex = 0

    private let model: DSAnimatedTextModel
    private let selection: Binding<Int>?

    /// Creates an animated text.
    ///
    /// - Parameters:
    ///   - model: The strings, their style and how they change.
    ///   - selection: The index of the string to show. When `nil`, the component changes
    ///     string on its own. An index out of range wraps around.
    public init(
        model: DSAnimatedTextModel,
        selection: Binding<Int>? = nil
    ) {
        self.model = model
        self.selection = selection
    }

    public var body: some View {
        ZStack {
            if let text = currentText {
                DSText(model: DSTextModel(text: text, textType: model.textType))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .id(currentIndex)
                    .transition(DSAnimatedTextTransition(type: effectiveType))
            }
        }
        .animation(DSAnimation.textChange, value: currentIndex)
        .accessibilityAddTraits(.updatesFrequently)
        .task(id: schedule) {
            await advance()
        }
    }

    private var schedule: DSAnimatedTextSchedule {
        DSAnimatedTextSchedule(
            autoplays: autoplays,
            count: model.texts.count,
            interval: model.interval
        )
    }

    private var autoplays: Bool {
        selection == nil && model.cycles
    }

    private var effectiveType: DSAnimatedTextType {
        reduceMotion ? .fade : model.type
    }

    private var currentIndex: Int {
        model.resolvedIndex(selection?.wrappedValue ?? automaticIndex)
    }

    private var currentText: LocalizedStringResource? {
        model.texts.indices.contains(currentIndex) ? model.texts[currentIndex] : nil
    }

    private func advance() async {
        guard autoplays else {
            return
        }
        while !Task.isCancelled {
            try? await Task.sleep(for: model.interval)
            guard !Task.isCancelled else {
                return
            }
            automaticIndex = model.index(after: automaticIndex)
        }
    }
}

private struct DSAnimatedTextSchedule: Hashable {

    let autoplays: Bool
    let count: Int
    let interval: Duration
}

#if DEBUG

private let previewTexts: [LocalizedStringResource] = [
    "Fast delivery",
    "Fresh food",
    "Great prices"
]

#Preview("DSAnimatedText · Every type") {
    DSPreviewCanvas {
        ForEach(DSAnimatedTextType.allCases, id: \.self) { type in
            DSAnimatedText(
                model: DSAnimatedTextModel(
                    texts: previewTexts,
                    textType: .title2,
                    type: type,
                    interval: .seconds(2)
                )
            )
        }
    }
}

#Preview("DSAnimatedText · Interactive") {
    @Previewable @State var index = 0
    @Previewable @State var type = DSAnimatedTextType.flip
    @Previewable @State var isManual = false

    DSPreviewCanvas {
        DSAnimatedText(
            model: DSAnimatedTextModel(
                texts: previewTexts,
                textType: .title,
                type: type,
                interval: .seconds(2)
            ),
            selection: isManual ? $index : nil
        )
        Picker("Type", selection: $type) {
            ForEach(DSAnimatedTextType.allCases, id: \.self) { type in
                Text(verbatim: "\(type)")
                    .tag(type)
            }
        }
        Toggle("Manual", isOn: $isManual)
        Button("Next") {
            index += 1
        }
        .disabled(!isManual)
        Text(verbatim: "Index: \(index)")
    }
}

#Preview("DSAnimatedText · Right to left") {
    DSPreviewCanvas {
        DSAnimatedText(
            model: DSAnimatedTextModel(
                texts: previewTexts,
                textType: .title,
                interval: .seconds(2)
            )
        )
    }
    .environment(\.layoutDirection, .rightToLeft)
}

#Preview("DSAnimatedText · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSAnimatedText(
            model: DSAnimatedTextModel(
                texts: [
                    "A long headline that has to wrap onto several lines",
                    "Another long headline for the next change"
                ],
                textType: .title,
                interval: .seconds(2)
            )
        )
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#endif
