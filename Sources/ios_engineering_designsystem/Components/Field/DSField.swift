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
/// ## Date of birth
///
/// With ``DSFieldType/dateOfBirth(invalidMessage:)`` the field accepts eight digits and writes the
/// slashes of `dd/MM/yyyy` while typing. The date is `nil` until the text is a real day between 1900
/// and today. It uses the Gregorian calendar and noon in the device time zone.
///
/// ```swift
/// DSField(
///     model: DSFieldModel(
///         title: "Date of birth",
///         prompt: "dd/mm/yyyy",
///         type: .dateOfBirth(invalidMessage: "Write a valid date.")
///     ),
///     date: $birthDate
/// )
/// ```
///
/// An error message in the model replaces the invalid date message.
///
/// ## Phone number
///
/// With ``DSFieldType/phone`` the field accepts ten digits and writes `(##) ##-##-##-##` while typing.
/// Separators appear only before a following digit, so deleting never leaves one behind.
/// The bound text holds the digits alone, such as `5625068370`. A leading `+52` is removed.
///
/// ```swift
/// DSField(
///     model: DSFieldModel(
///         title: "Phone",
///         prompt: "(00) 00-00-00-00",
///         type: .phone
///     ),
///     text: $phone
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

    @State private var maskedText = ""

    #if !os(watchOS)
    @State private var selection: TextSelection?
    #endif

    @Binding private var text: String

    private let date: Binding<Date?>?

    private let model: DSFieldModel

    /// Creates a text field.
    ///
    /// - Parameters:
    ///   - model: The title, prompt, variant and error.
    ///   - text: The edited value.
    public init(model: DSFieldModel, text: Binding<String>) {
        self.model = model
        self._text = text
        self.date = nil
    }

    /// Creates a date of birth field.
    ///
    /// - Parameters:
    ///   - model: The title, prompt, error and a ``DSFieldType/dateOfBirth(invalidMessage:)`` type.
    ///   - date: The entered day, or `nil` while the text is incomplete or not valid.
    public init(model: DSFieldModel, date: Binding<Date?>) {
        self.model = model
        self._text = .constant("")
        self.date = date
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing4) {
            Text(model.title)
                .font(theme.typography.label)
                .foregroundStyle(theme.colors.textSecondary)
                .accessibilityHidden(true)
            input
                .dsFieldInputConfiguration(for: model.type)
                .onChange(of: editedText.wrappedValue, initial: true) { oldValue, newValue in
                    textDidChange(from: oldValue, to: newValue)
                }
                .onChange(of: text, initial: true) { _, newValue in
                    phoneDidChange(to: newValue)
                }
                .onChange(of: date?.wrappedValue, initial: true) { _, newValue in
                    dateDidChange(to: newValue)
                }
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
                .accessibilityHint(errorMessage.map { Text($0) } ?? Text(verbatim: ""))
            errorLabel
                .transition(.opacity)
        }
        .animation(reduceMotion ? nil : DSAnimation.standard, value: errorMessage != nil)
    }

    @ViewBuilder
    private var input: some View {
        switch model.type {
        case .text, .email:
            TextField(text: $text, prompt: prompt) {
                Text(model.title)
            }
        case .password:
            SecureField(text: $text, prompt: prompt) {
                Text(model.title)
            }
        case .dateOfBirth, .phone:
            maskedTextField
        }
    }

    private var maskedTextField: some View {
        #if os(watchOS)
        TextField(text: editedText, prompt: prompt) {
            Text(model.title)
        }
        #else
        TextField(
            text: editedText,
            selection: $selection,
            prompt: prompt
        ) {
            Text(model.title)
        }
        #endif
    }

    @ViewBuilder
    private var errorLabel: some View {
        if let errorMessage {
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

    private var editedText: Binding<String> {
        date != nil || model.type == .phone ? $maskedText : $text
    }

    private var errorMessage: LocalizedStringResource? {
        model.errorMessage ?? invalidDateMessage
    }

    private var invalidDateMessage: LocalizedStringResource? {
        guard case .dateOfBirth(let message) = model.type else {
            return nil
        }
        let value = editedText.wrappedValue
        let isInvalid = DSDateOfBirthFormat.isComplete(value) && DSDateOfBirthFormat.date(from: value) == nil
        return isInvalid ? message : nil
    }

    private var prompt: Text? {
        model.prompt.map { Text($0) }
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: DSRadius.radius12)
    }

    private var borderColor: Color {
        if errorMessage != nil {
            return theme.colors.error
        }
        return isFocused ? theme.colors.borderFocused : theme.colors.border
    }

    private func textDidChange(
        from oldValue: String,
        to newValue: String
    ) {
        guard let masked = masked(newValue) else {
            return
        }
        guard masked == newValue else {
            apply(from: oldValue, to: newValue)
            return
        }
        guard oldValue != newValue else {
            return
        }
        store(masked)
    }

    private func apply(
        from oldValue: String,
        to newValue: String
    ) {
        let cursor = cursorOffset(in: newValue)
        let edit = model.type == .phone
            ? DSPhoneFormat.edit(
                from: oldValue,
                to: newValue,
                cursor: cursor
            )
            : DSDateOfBirthFormat.edit(
                from: oldValue,
                to: newValue,
                cursor: cursor
            )
        editedText.wrappedValue = edit.text
        moveCursor(to: edit.cursor, in: edit.text)
    }

    private func cursorOffset(in value: String) -> Int {
        #if !os(watchOS)
        if case .selection(let range) = selection?.indices {
            return min(range.lowerBound.utf16Offset(in: value), value.count)
        }
        #endif
        return value.count
    }

    private func moveCursor(
        to offset: Int,
        in value: String
    ) {
        #if !os(watchOS)
        let index = value.index(value.startIndex, offsetBy: offset)
        selection = TextSelection(insertionPoint: index)
        #endif
    }

    private func masked(_ value: String) -> String? {
        switch model.type {
        case .dateOfBirth:
            DSDateOfBirthFormat.masked(value)
        case .phone:
            DSPhoneFormat.masked(value)
        case .text, .email, .password:
            nil
        }
    }

    private func store(_ masked: String) {
        if model.type == .phone {
            text = DSPhoneFormat.digits(in: masked)
            return
        }
        guard let date else {
            return
        }
        let parsed = DSDateOfBirthFormat.date(from: masked)
        if !DSDateOfBirthFormat.isSameDay(parsed, date.wrappedValue) {
            date.wrappedValue = parsed
        }
    }

    private func phoneDidChange(to newValue: String) {
        guard model.type == .phone, DSPhoneFormat.digits(in: maskedText) != newValue else {
            return
        }
        maskedText = DSPhoneFormat.masked(newValue)
    }

    private func dateDidChange(to newValue: Date?) {
        let parsed = DSDateOfBirthFormat.date(from: maskedText)
        guard date != nil, !DSDateOfBirthFormat.isSameDay(parsed, newValue) else {
            return
        }
        maskedText = newValue.map(DSDateOfBirthFormat.text(from:)) ?? ""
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

#Preview("DSField · Phone") {
    @Previewable @State var phone = ""
    DSPreviewCanvas {
        DSField(
            model: DSFieldModel(
                title: "Phone",
                prompt: "(00) 00-00-00-00",
                type: .phone
            ),
            text: $phone
        )
        Text(verbatim: "Digits: \(phone)")
        Button {
            phone = "5625068370"
        } label: {
            Text(verbatim: "Set number")
        }
        Button {
            phone = ""
        } label: {
            Text(verbatim: "Clear")
        }
    }
}

#Preview("DSField · Date of birth") {
    @Previewable @State var birthDate: Date?
    DSPreviewCanvas {
        DSField(
            model: DSFieldModel(
                title: "Date of birth",
                prompt: "dd/mm/yyyy",
                type: .dateOfBirth(invalidMessage: "Write a valid date.")
            ),
            date: $birthDate
        )
        Text(verbatim: "Date: \(birthDate?.formatted(date: .long, time: .shortened) ?? "nil")")
        Button {
            birthDate = .now
        } label: {
            Text(verbatim: "Set today")
        }
        Button {
            birthDate = nil
        } label: {
            Text(verbatim: "Clear")
        }
    }
}

#endif
