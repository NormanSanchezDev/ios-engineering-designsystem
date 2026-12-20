//
//  DSFieldType.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

/// The kind of value edited by ``DSField``.
public enum DSFieldType: Sendable {

    /// Free text.
    case text

    /// An email address.
    case email

    /// A secret, hidden while typing.
    case password

    var disablesAutocorrection: Bool {
        self != .text
    }
}
