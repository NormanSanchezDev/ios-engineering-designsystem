//
//  View+DSDialog.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

public extension View {

    /// Presents a themed modal dialog over this view.
    ///
    /// The dialog covers only the view it is applied to, so apply it to the root of the screen.
    /// Navigation and tab bars outside that view stay uncovered. Choosing an action closes
    /// the dialog and then runs it. Tapping outside does nothing.
    ///
    /// VoiceOver treats the dialog as modal, and its escape gesture runs the secondary action.
    ///
    /// ```swift
    /// content
    ///     .showDSDialog(
    ///         isShowing: $confirmsDelete,
    ///         model: DSDialogModel(
    ///             title: "Delete the file?",
    ///             message: "This cannot be undone.",
    ///             primaryButton: DSButtonModel(title: "Delete", type: .destructive),
    ///             secondaryButton: DSButtonModel(title: "Cancel", type: .secondary)
    ///         ),
    ///         onPrimary: delete
    ///     )
    /// ```
    ///
    /// - Parameters:
    ///   - isShowing: Whether the dialog is presented.
    ///   - model: The texts and buttons.
    ///   - onPrimary: Performed by the primary button.
    ///   - onSecondary: Performed by the secondary button.
    /// - Returns: A view that presents the dialog.
    func showDSDialog(
        isShowing: Binding<Bool>,
        model: DSDialogModel,
        onPrimary: @escaping () -> Void = {},
        onSecondary: @escaping () -> Void = {}
    ) -> some View {
        modifier(
            DSDialogModifier(
                isShowing: isShowing,
                model: model,
                onPrimary: onPrimary,
                onSecondary: onSecondary
            )
        )
    }
}
