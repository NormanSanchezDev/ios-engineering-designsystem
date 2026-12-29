//
//  DSMediaTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import AVFoundation
import Testing
@testable import ios_engineering_designsystem

@Suite("Lottie and video")
@MainActor
struct DSMediaTests {

    private let videoURL = URL(filePath: "/dev/null")

    @Test("Given a bundled animation, when loading it, then it is found")
    func loadExistingAnimation() async {
        let source = DSLottieSource.named("DSPreviewPulse", bundle: DSLottieTestBundle.package)

        let animation = await source.load()

        #expect(animation != nil)
    }

    @Test("Given a missing animation, when loading it, then there is none")
    func loadMissingAnimation() async {
        let source = DSLottieSource.named("Missing", bundle: DSLottieTestBundle.package)

        let animation = await source.load()

        #expect(animation == nil)
    }

    @Test("Given a looping muted model, when creating the playback, then it loops without sound")
    func loopingPlayback() {
        let model = DSVideoModel(
            url: videoURL,
            accessibilityLabel: "Video",
            loops: true,
            isMuted: true
        )

        let playback = DSVideoPlayback(model: model)

        #expect(playback.looper != nil)
        #expect(playback.player.isMuted)
    }

    @Test("Given a default model, when creating the playback, then it plays once with sound")
    func singlePlayback() {
        let model = DSVideoModel(url: videoURL, accessibilityLabel: "Video")

        let playback = DSVideoPlayback(model: model)

        #expect(playback.looper == nil)
        #expect(!playback.player.isMuted)
        #expect(playback.player.items().count == 1)
    }
}
