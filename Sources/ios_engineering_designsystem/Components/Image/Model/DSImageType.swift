//
//  DSImageType.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import Foundation

/// Semantic variants of ``DSImage``.
public enum DSImageType: Sendable {

    /// A wide image that fills the available width.
    case banner

    /// A small square preview.
    case thumbnail

    /// A circular picture of a person.
    case avatar

    var aspectRatio: CGFloat {
        self == .banner ? DSShapes.bannerRatio : DSShapes.squareRatio
    }

    var width: CGFloat {
        switch self {
        case .banner:
            .infinity
        case .thumbnail:
            DSHeight.thumbnail
        case .avatar:
            DSHeight.avatar
        }
    }

    var cornerRadius: CGFloat {
        self == .avatar ? DSHeight.avatar / 2 : DSRadius.radious12
    }
}
