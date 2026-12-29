//
//  DSLabelType.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

import SwiftUI

/// The meaning of a ``DSLabel``.
public enum DSLabelType: Sendable, CaseIterable {

    /// Something failed.
    case error

    /// An operation completed.
    case success

    /// Something needs attention.
    case warning

    /// Neutral information.
    case info

    var symbol: String {
        switch self {
        case .error:
            "exclamationmark.circle"
        case .success:
            "checkmark.circle"
        case .warning:
            "exclamationmark.triangle"
        case .info:
            "info.circle"
        }
    }

    func color(in colors: DSColors) -> Color {
        switch self {
        case .error:
            colors.error
        case .success:
            colors.success
        case .warning:
            colors.warning
        case .info:
            colors.info
        }
    }

    func fill(in colors: DSColors) -> Color {
        switch self {
        case .error:
            colors.errorContainer
        case .success:
            colors.successContainer
        case .warning:
            colors.warningContainer
        case .info:
            colors.infoContainer
        }
    }
}
