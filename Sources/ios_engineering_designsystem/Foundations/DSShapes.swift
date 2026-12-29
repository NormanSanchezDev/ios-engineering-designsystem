//
//  DSShapes.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import Foundation

/// The shared shape proportions and strokes.
///
/// ## Overview
///
/// Use these values so your surfaces match the components.
///
/// ```swift
/// image
///     .aspectRatio(DSShapes.bannerRatio, contentMode: .fit)
/// ```
public enum DSShapes: Sendable {

    /// The width of a border.
    public static let borderWidth: CGFloat = 1

    /// The aspect ratio of a square.
    public static let squareRatio: CGFloat = 1

    /// The aspect ratio of a banner or a video.
    public static let bannerRatio: CGFloat = 16 / 9
}
