//
//  View+DSAlert.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 23/12/26.
//

import SwiftUI

public extension View {

    /// Presents a themed alert with a single button that closes it.
    ///
    /// Use it in place of the system `alert` to keep the branding of the theme. For a decision
    /// with its own actions use `showDSDialog(isShowing:model:onPrimary:onSecondary:)`.
    ///
    /// The alert covers only the view it is applied to, so apply it to the root of the screen.
    ///
    /// ```swift
    /// content
    ///     .dsAlert(
    ///         DSAlertModel(
    ///             title: "Sign in failed",
    ///             description: "Check your connection and try again.",
    ///             dismissTitle: "Close",
    ///             isPresented: $isShowingError
    ///         )
    ///     )
    /// ```
    ///
    /// - Parameter model: The texts and the presentation state.
    /// - Returns: A view that presents the alert.
    func dsAlert(_ model: DSAlertModel) -> some View {
        showDSDialog(
            isShowing: model.isPresented,
            model: model.dialog
        )
    }
}

#if DEBUG

private struct DSAlertPreviewContent: View {

    @State private var showsDescription = false
    @State private var showsTitle = false

    var body: some View {
        VStack(spacing: DSSpacing.spacing16) {
            Button("With description") {
                showsDescription = true
            }

            Button("Title only") {
                showsTitle = true
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .dsAlert(
            DSAlertModel(
                title: "Sign in failed",
                description: "Check your connection and try again.",
                dismissTitle: "Close",
                isPresented: $showsDescription
            )
        )
        .dsAlert(
            DSAlertModel(
                title: "Saved",
                isPresented: $showsTitle
            )
        )
        .frame(height: DSHeight.carousel)
    }
}

#Preview("Alert · Interactive") {
    DSPreviewCanvas {
        DSAlertPreviewContent()
    }
}

#Preview("Alert · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSAlertPreviewContent()
    }
    .dynamicTypeSize(.accessibility3)
    .preferredColorScheme(.dark)
}

#endif
