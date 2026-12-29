//
//  DSAlertModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 23/12/26.
//

import SwiftUI

/// Configuration of a design system alert, presented with `dsAlert(_:)`.
public struct DSAlertModel {

    let title: LocalizedStringResource
    let description: LocalizedStringResource?
    let dismissTitle: LocalizedStringResource
    let isPresented: Binding<Bool>

    /// Creates an alert configuration.
    ///
    /// - Parameters:
    ///   - title: The event the alert is about.
    ///   - description: What happened and what to do. `nil` shows only the title.
    ///   - dismissTitle: The label of the button that closes the alert. `nil` reads OK.
    ///   - isPresented: Whether the alert is presented.
    public init(
        title: LocalizedStringResource,
        description: LocalizedStringResource? = nil,
        dismissTitle: LocalizedStringResource? = nil,
        isPresented: Binding<Bool>
    ) {
        self.title = title
        self.description = description
        self.dismissTitle = dismissTitle ?? LocalizedStringResource("OK", bundle: #bundle)
        self.isPresented = isPresented
    }

    var dialog: DSDialogModel {
        DSDialogModel(
            title: title,
            message: description,
            primaryButton: DSButtonModel(title: dismissTitle)
        )
    }
}
