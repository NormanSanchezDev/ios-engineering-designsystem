//
//  DSButtonProviderModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// Configuration of ``DSButtonProvider``.
public struct DSButtonProviderModel {

    let provider: DSProvider
    let label: DSProviderLabel
    let style: DSProviderStyle
    let shape: DSProviderShape

    /// Creates a provider button configuration.
    ///
    /// - Parameters:
    ///   - provider: The identity provider.
    ///   - label: The call to action.
    ///   - style: The color mode. Facebook and LinkedIn ignore it.
    ///   - shape: The outline.
    public init(
        provider: DSProvider,
        label: DSProviderLabel = .signIn,
        style: DSProviderStyle = .automatic,
        shape: DSProviderShape = .rectangular
    ) {
        self.provider = provider
        self.label = label
        self.style = style
        self.shape = shape
    }

    var title: LocalizedStringResource {
        switch (provider, label) {
        case (.apple, .signIn):
            LocalizedStringResource("Sign in with Apple", bundle: #bundle)
        case (.apple, .signUp):
            LocalizedStringResource("Sign up with Apple", bundle: #bundle)
        case (.apple, .continueWith):
            LocalizedStringResource("Continue with Apple", bundle: #bundle)
        case (.google, .signIn):
            LocalizedStringResource("Sign in with Google", bundle: #bundle)
        case (.google, .signUp):
            LocalizedStringResource("Sign up with Google", bundle: #bundle)
        case (.google, .continueWith):
            LocalizedStringResource("Continue with Google", bundle: #bundle)
        case (.facebook, .signIn):
            LocalizedStringResource("Login with Facebook", bundle: #bundle)
        case (.facebook, .signUp), (.facebook, .continueWith):
            LocalizedStringResource("Continue with Facebook", bundle: #bundle)
        case (.linkedin, .signIn):
            LocalizedStringResource("Sign in with LinkedIn", bundle: #bundle)
        case (.linkedin, .signUp):
            LocalizedStringResource("Sign up with LinkedIn", bundle: #bundle)
        case (.linkedin, .continueWith):
            LocalizedStringResource("Continue with LinkedIn", bundle: #bundle)
        }
    }
}
