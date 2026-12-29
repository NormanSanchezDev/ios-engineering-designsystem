//
//  DSProvider.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

/// An identity provider a person can sign in with.
public enum DSProvider: Sendable, Identifiable, CaseIterable {

    /// Sign in with Apple.
    case apple

    /// Sign in with Google.
    case google

    /// Facebook Login.
    case facebook

    /// Sign In with LinkedIn.
    case linkedin

    /// The provider itself, so lists can iterate over every case.
    public var id: Self { self }
}
