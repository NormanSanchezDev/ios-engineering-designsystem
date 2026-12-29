//
//  DSVideoSource.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 21/12/26.
//

import Foundation

/// Where ``DSVideoBackground`` reads its video from.
///
/// ```swift
/// let appVideo = DSVideoSource.named("intro")
/// let packageVideo = DSVideoSource.named("intro", bundle: .module, fileExtension: "mov")
/// let designSystemVideo = DSVideoSource.designSystem(.deliverySad)
/// ```
public enum DSVideoSource: Hashable, Sendable {

    /// A video file in a bundle, without its extension. The bundle is the app bundle unless
    /// another one is passed, such as `.module` from a Swift package.
    case named(
        String,
        bundle: Bundle = .main,
        fileExtension: String = "mp4"
    )

    /// A video that ships with the Design System.
    case designSystem(DSVideoAsset)

    /// Several videos of the Design System, shown one after another in this order.
    case designSystemFor([DSVideoAsset])

    /// A remote or local video.
    case url(URL)

    var urls: [URL] {
        switch self {
        case let .named(
            name,
            bundle,
            fileExtension
        ):
            [bundle.url(forResource: name, withExtension: fileExtension)].compactMap(\.self)
        case let .designSystem(asset):
            [Self.url(of: asset)].compactMap(\.self)
        case let .designSystemFor(assets):
            assets.compactMap(Self.url(of:))
        case let .url(url):
            [url]
        }
    }

    var url: URL? {
        urls.first
    }

    private static func url(of asset: DSVideoAsset) -> URL? {
        Bundle.module.url(forResource: asset.rawValue, withExtension: "mp4")
    }
}
