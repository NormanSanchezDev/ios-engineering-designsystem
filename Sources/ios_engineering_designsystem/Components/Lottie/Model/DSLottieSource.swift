//
//  DSLottieSource.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import Foundation
import Lottie

/// Where ``DSLottie`` reads its animation from.
public enum DSLottieSource: Hashable, Sendable {

    /// A JSON file in a bundle, without its extension.
    case named(String, bundle: Bundle = .main)

    /// A remote or local JSON file.
    case url(URL)

    func load() async -> LottieAnimation? {
        switch self {
        case let .named(name, bundle):
            LottieAnimation.named(name, bundle: bundle)
        case let .url(url):
            await LottieAnimation.loadedFrom(url: url)
        }
    }
}
