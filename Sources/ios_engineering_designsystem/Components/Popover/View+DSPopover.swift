//
//  View+DSPopover.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

public extension View {

    /// Presents a popover with an optional title and a description, anchored to this view.
    ///
    /// The popover keeps its popover style in compact size classes.
    ///
    /// ```swift
    /// Button("Help") {
    ///     showsHelp = true
    /// }
    /// .showDSPopover(
    ///     isShowing: $showsHelp,
    ///     title: "Help",
    ///     description: "Explains this screen."
    /// )
    /// ```
    ///
    /// - Parameters:
    ///   - isShowing: Whether the popover is presented.
    ///   - title: An optional heading.
    ///   - description: The explanation to display.
    ///   - arrowEdge: The edge of the anchor where the arrow appears.
    ///   - attachmentAnchor: The point of this view the popover attaches to.
    /// - Returns: A view that presents the popover.
    func showDSPopover(
        isShowing: Binding<Bool>,
        title: LocalizedStringResource? = nil,
        description: LocalizedStringResource,
        arrowEdge: Edge? = .top,
        attachmentAnchor: PopoverAttachmentAnchor = .rect(.bounds)
    ) -> some View {
        popover(
            isPresented: isShowing,
            attachmentAnchor: attachmentAnchor,
            arrowEdge: arrowEdge
        ) {
            DSPopover(
                title: title,
                description: description
            )
            .presentationCompactAdaptation(.popover)
        }
    }
}
