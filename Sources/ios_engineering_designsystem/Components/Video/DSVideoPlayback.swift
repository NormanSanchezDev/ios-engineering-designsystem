//
//  DSVideoPlayback.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import AVFoundation

@MainActor
struct DSVideoPlayback {

    let player: AVQueuePlayer
    let looper: AVPlayerLooper?

    init(model: DSVideoModel) {
        let item = AVPlayerItem(url: model.url)
        let player = AVQueuePlayer()

        player.isMuted = model.isMuted

        if model.loops {
            looper = AVPlayerLooper(player: player, templateItem: item)
        } else {
            looper = nil
            player.insert(item, after: nil)
        }

        self.player = player
    }
}
