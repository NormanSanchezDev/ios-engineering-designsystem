//
//  View+DSSheet.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

public extension View {

    /// Presents a sheet with a title, a close button and scrollable content.
    ///
    /// The system provides the material, the drag to dismiss gesture and the focus handling.
    /// The theme of the presenting view is applied to the sheet.
    ///
    /// ```swift
    /// Button("Filters") {
    ///     showsFilters = true
    /// }
    /// .showDSSheet(
    ///     isShowing: $showsFilters,
    ///     model: DSSheetModel(title: "Filters", closeLabel: "Close")
    /// ) {
    ///     FiltersView()
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - isShowing: Whether the sheet is presented.
    ///   - model: The title, close label and detents.
    ///   - content: The views of the sheet.
    /// - Returns: A view that presents the sheet.
    func showDSSheet<Content: View>(
        isShowing: Binding<Bool>,
        model: DSSheetModel,
        @ViewBuilder content: @escaping () -> Content
    ) -> some View {
        sheet(isPresented: isShowing) {
            DSSheet(model: model, content: content)
        }
    }
}
