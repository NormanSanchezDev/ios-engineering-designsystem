//
//  DSFieldType.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import Foundation

/// The kind of value edited by ``DSField``.
public enum DSFieldType: Equatable, Sendable {

    /// Free text.
    case text

    /// An email address.
    case email

    /// A secret, hidden while typing.
    case password

    /// A date of birth typed as `dd/MM/yyyy`.
    ///
    /// The message explains a complete date that does not exist, is in the future or is before 1900.
    case dateOfBirth(invalidMessage: LocalizedStringResource)

    /// A ten digit phone number shown as `(##) ##-##-##-##`.
    ///
    /// The bound text keeps only the digits.
    case phone

    var disablesAutocorrection: Bool {
        switch self {
        case .text:
            false
        case .email, .password, .dateOfBirth, .phone:
            true
        }
    }
}
