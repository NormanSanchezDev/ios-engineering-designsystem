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

    static let avatar: CGFloat = 48

    static let thumbnail: CGFloat = 80

    #if os(visionOS)
    static let minimumTarget: CGFloat = 60
    #elseif os(macOS)
    static let minimumTarget: CGFloat = 28
    #else
    static let minimumTarget: CGFloat = 44
    #endif
}
