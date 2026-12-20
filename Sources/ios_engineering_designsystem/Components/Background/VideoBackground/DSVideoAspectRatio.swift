//
//  DSVideoAspectRatio.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import AVFoundation

/// Reads the displayed proportions of a video, so it can fill a space without bars.
enum DSVideoAspectRatio {

    static func ratio(of url: URL) async -> CGFloat? {
        let asset = AVURLAsset(url: url)
        guard let track = try? await asset.loadTracks(withMediaType: .video).first else {
            return nil
        }
        guard let (size, transform) = try? await track.load(.naturalSize, .preferredTransform) else {
            return nil
        }
        return ratio(of: size.applying(transform))
    }

    static func ratio(of size: CGSize) -> CGFloat? {
        let height = abs(size.height)
        guard height > 0 else {
            return nil
        }
        return abs(size.width) / height
    }
}
