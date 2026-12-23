//
//  DSField.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// A labeled text input with an optional error message.
///
/// ## Overview
///
/// Use `DSField` for one line of text in forms. The value lives in the caller through a binding,
/// and the caller decides when to show an error.
///
/// ```swift
/// DSField(
///     model: DSFieldModel(
///         title: "Email",
///         prompt: "name@example.com",
///         type: .email
///     ),
///     text: $email
/// )
/// ```
///
/// ## Accessibility
///
/// The input takes the title as its label and the error as its hint.
/// The error shows a symbol, so color is not the only signal.
///
/// ## Platforms
///
/// Available on every supported platform. Keyboard type applies on iOS and visionOS.
public struct DSField: View {

    @Environment(\.dsTheme) private var theme

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @FocusState private var isFocused: Bool

    @Binding private var text: String

    private let model: DSFieldModel

    /// Creates a text field.
    ///
    /// - Parameters:
    ///   - model: The title, prompt, variant and error.
    ///   - text: The edited value.
    public init(model: DSFieldModel, text: Binding<String>) {
        self.model = model
        self._text = text
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing4) {
            Text(model.title)
                .font(theme.typography.label)
                .foregroundStyle(theme.colors.textSecondary)
                .accessibilityHidden(true)
            input
                .focused($isFocused)
                .textFieldStyle(.plain)
                .autocorrectionDisabled(model.type.disablesAutocorrection)
                .font(theme.typography.body)
                .foregroundStyle(theme.colors.textPrimary)
                .padding(.horizontal, DSSpacing.spacing12)
                .frame(minHeight: DSHeight.minimumTarget)
                .background(theme.colors.surface, in: shape)
                .overlay {
                    shape.strokeBorder(borderColor, lineWidth: DSShapes.borderWidth)
                }
                .accessibilityLabel(Text(model.title))
                .accessibilityHint(model.errorMessage.map { Text($0) } ?? Text(verbatim: ""))
            errorLabel
                .transition(.opacity)
        }
        .animation(reduceMotion ? nil : DSAnimation.standard, value: model.errorMessage != nil)
    }

    @ViewBuilder
    private var input: some View {
        switch model.type {
        case .text:
            TextField(text: $text, prompt: prompt) {
                Text(model.title)
            }
        case .email:
            emailInput
        case .password:
            SecureField(text: $text, prompt: prompt) {
                Text(model.title)
            }
            .textContentType(.password)
        }
    }

    private var emailInput: some View {
        TextField(text: $text, prompt: prompt) {
            Text(model.title)
        }
        .textContentType(.emailAddress)
        #if os(iOS) || os(visionOS)
        .keyboardType(.emailAddress)
        .textInputAutocapitalization(.never)
        #endif
    }

    @ViewBuilder
    private var errorLabel: some View {
        if let errorMessage = model.errorMessage {
            Label {
                Text(errorMessage)
            } icon: {
                Image(systemName: "exclamationmark.circle")
                    .accessibilityHidden(true)
            }
            .font(theme.typography.caption)
            .foregroundStyle(theme.colors.error)
        }
    }

    private var prompt: Text? {
        model.prompt.map { Text($0) }
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: DSRadius.radius12)
    }

    private var borderColor: Color {
        if model.errorMessage != nil {
            return theme.colors.error
        }
        return isFocused ? theme.colors.borderFocused : theme.colors.border
    }
}

#if DEBUG

#Preview("DSField · Interactive") {
    @Previewable @State var email = ""
    @Previewable @State var password = ""
    DSPreviewCanvas {
        DSField(
            model: DSFieldModel(
                title: "Email",
                prompt: "name@example.com",
                type: .email,
                errorMessage: email.isEmpty || email.contains("@") ? nil : "Write a valid email."
            ),
            text: $email
        )
        DSField(
            model: DSFieldModel(
                title: "Password",
                type: .password,
                errorMessage: password.isEmpty || password.count >= 8 ? nil : "Use at least 8 characters."
            ),
            text: $password
        )
        Text(verbatim: "Email: \(email) · Password length: \(password.count)")
    }
}

#Preview("DSField · Dark · Accessibility size") {
    @Previewable @State var name = "A long value that does not fit"
    DSPreviewCanvas {
        DSField(model: DSFieldModel(title: "Full name"), text: $name)
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#endif
