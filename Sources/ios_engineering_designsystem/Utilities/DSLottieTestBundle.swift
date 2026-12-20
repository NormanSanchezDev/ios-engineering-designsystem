//
//  DSLottieTestBundle.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation

#if DEBUG

/// Exposes the package resources to unit tests.
internal enum DSLottieTestBundle {

    static let package: Bundle = .module
}

#endif
