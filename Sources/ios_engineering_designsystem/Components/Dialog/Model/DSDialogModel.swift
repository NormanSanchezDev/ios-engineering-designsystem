//
//  DSDialogModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

/// Configuration of a design system dialog.
public struct DSDialogModel {

    let title: LocalizedStringResource
    let message: LocalizedStringResource?
    let primaryButton: DSButtonModel
    let secondaryButton: DSButtonModel?

    /// Creates a dialog configuration.
    ///
    /// - Parameters:
    ///   - title: The question or event the dialog is about.
    ///   - message: The consequence of the decision. `nil` shows only the title.
    ///   - primaryButton: The main action. Use the `destructive` type when it removes data.
    ///   - secondaryButton: The alternative action, usually cancel.
    public init(
        title: LocalizedStringResource,
        message: LocalizedStringResource?,
        primaryButton: DSButtonModel,
        secondaryButton: DSButtonModel? = nil
    ) {
        self.title = title
        self.message = message
        self.primaryButton = primaryButton
        self.secondaryButton = secondaryButton
    }
}
