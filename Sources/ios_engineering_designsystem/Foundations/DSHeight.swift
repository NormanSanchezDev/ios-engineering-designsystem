//
//  DSHeight.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import Foundation

/// The shared size scale.
public enum DSHeight: Sendable {

    static let height80: Int = 80

    /// Height of an avatar.
    public static let avatar: CGFloat = 48

    /// Height of a thumbnail.
    public static let thumbnail: CGFloat = 80

    /// Suggested height of a vertical carousel.
    public static let carousel: CGFloat = 320

    #if os(visionOS)
    /// Smallest comfortable touch or pointer target on this platform.
    public static let minimumTarget: CGFloat = 60
    #elseif os(macOS)
    /// Smallest comfortable touch or pointer target on this platform.
    public static let minimumTarget: CGFloat = 28
    #else
    /// Smallest comfortable touch or pointer target on this platform.
    public static let minimumTarget: CGFloat = 44
    #endif
}
