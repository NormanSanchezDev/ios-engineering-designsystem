//
//  DSProviderLabel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

/// The call to action written on a ``DSButtonProvider``.
///
/// Each provider allows only a few phrases. Facebook has no sign-up phrase, so
/// ``signUp`` reads "Continue with Facebook" there.
public enum DSProviderLabel: Sendable {

    /// "Sign in with" the provider.
    case signIn

    /// "Sign up with" the provider.
    case signUp

    /// "Continue with" the provider.
    case continueWith
}
