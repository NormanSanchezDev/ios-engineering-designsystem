//
//  DSCardBackground.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// The image shown behind the content of ``DSCard``.
public enum DSCardBackground {

    /// An image already available, such as an asset.
    case image(Image)

    /// A remote image. The card keeps its own surface while it loads or if it fails.
    case url(URL)
}
