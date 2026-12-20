//
//  DSCardModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Configuration of ``DSCard``.
public struct DSCardModel {

    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey?
    let type: DSCardType
    let leadingIcon: String?
    let trailingIcon: String?
    let background: DSCardBackground?

    /// Creates a card configuration.
    ///
    /// - Parameters:
    ///   - title: The subject of the card.
    ///   - subtitle: Supporting text below the title.
    ///   - type: The semantic variant.
    ///   - leadingIcon: A decorative SF Symbol before the title.
    ///   - trailingIcon: A decorative SF Symbol after the title, such as a chevron.
    ///   - background: A decorative image behind the content.
    public init(
        title: LocalizedStringKey,
        subtitle: LocalizedStringKey? = nil,
        type: DSCardType = .outlined,
        leadingIcon: String? = nil,
        trailingIcon: String? = nil,
        background: DSCardBackground? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.type = type
        self.leadingIcon = leadingIcon
        self.trailingIcon = trailingIcon
        self.background = background
    }
}
