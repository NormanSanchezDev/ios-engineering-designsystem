//
//  DSSheetModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

/// Configuration of a design system sheet.
public struct DSSheetModel {

    let title: LocalizedStringResource
    let closeLabel: LocalizedStringResource
    let detents: Set<PresentationDetent>

    /// Creates a sheet configuration.
    ///
    /// - Parameters:
    ///   - title: The heading of the sheet.
    ///   - closeLabel: What VoiceOver reads on the close button.
    ///   - detents: The heights the sheet can rest at.
    public init(
        title: LocalizedStringResource,
        closeLabel: LocalizedStringResource,
        detents: Set<PresentationDetent> = [
            .medium,
            .large
        ]
    ) {
        self.title = title
        self.closeLabel = closeLabel
        self.detents = detents
    }
}
