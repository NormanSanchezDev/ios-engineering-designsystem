//
//  DSVideoPlaylist.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 23/12/26.
//

import Foundation

/// The order in which ``DSVideoBackground`` shows its videos.
struct DSVideoPlaylist: Sendable {

    let urls: [URL]
    let loops: Bool

    func index(after index: Int) -> Int? {
        guard urls.count > 1 else {
            return nil
        }
        let next = index + 1
        if next < urls.count {
            return next
        }
        return loops ? 0 : nil
    }

    static func isEnding(
        time: TimeInterval,
        duration: TimeInterval,
        lead: TimeInterval
    ) -> Bool {
        guard duration.isFinite, duration > 0 else {
            return false
        }
        return time >= max(duration - lead, duration / 2)
    }
}
