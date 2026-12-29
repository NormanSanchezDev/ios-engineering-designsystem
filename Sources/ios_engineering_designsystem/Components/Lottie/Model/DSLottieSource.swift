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

    /// A JSON or dotLottie (`.lottie`) file in a bundle, without its extension.
    case named(String, bundle: Bundle = .main)

    /// A remote or local JSON or dotLottie (`.lottie`) file.
    case url(URL)

    func load() async -> LottieAnimationSource? {
        switch self {
        case let .named(name, bundle):
            if let animation = LottieAnimation.named(name, bundle: bundle) {
                return animation.animationSource
            }
            return try? await DotLottieFile.named(name, bundle: bundle).animationSource
        case let .url(url) where url.pathExtension.lowercased() == "lottie":
            return try? await DotLottieFile.loadedFrom(url: url).animationSource
        case let .url(url):
            return await LottieAnimation.loadedFrom(url: url)?.animationSource
        }
    }
}
