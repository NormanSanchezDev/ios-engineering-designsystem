//
//  DSWidth.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

/// The shared width scale.
public enum DSWidth: Sendable {

    /// Maximum width of a popover.
    public static let popover: CGFloat = 300

    /// Maximum width of a dialog.
    public static let dialog: CGFloat = 320

    /// Minimum width of a sheet on macOS.
    public static let sheet: CGFloat = 420
}
