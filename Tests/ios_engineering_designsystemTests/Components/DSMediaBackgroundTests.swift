//
//  DSMediaBackgroundTests.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import CoreGraphics
import Foundation
import Testing
@testable import ios_engineering_designsystem

@Suite("Media backgrounds")
struct DSMediaBackgroundTests {

    @Test("Given no scrim arguments, when creating the models, then they use the default fade")
    func defaults() throws {
        let url = try #require(URL(string: "https://example.com/a"))

        let image = DSImageBackgroundModel(url: url)
        let video = DSVideoBackgroundModel(source: .url(url))

        #expect(image.scrimOpacity == DSOpacity.mediaScrim)
        #expect(image.scrimEdge == .bottom)
        #expect(video.scrimOpacity == DSOpacity.darkness)
        #expect(video.scrimEdge == .all)
        #expect(video.loops)
    }

    @Test(
        "Given an opacity outside 0 to 1, when creating the models, then it is clamped",
        arguments: [(-0.5, 0.0), (0.25, 0.25), (3.0, 1.0)]
    )
    func clamps(value: Double, expected: Double) throws {
        let url = try #require(URL(string: "https://example.com/a"))

        let image = DSImageBackgroundModel(url: url, scrimOpacity: value)
        let video = DSVideoBackgroundModel(source: .url(url), scrimOpacity: value)

        #expect(image.scrimOpacity == expected)
        #expect(video.scrimOpacity == expected)
    }

    @Test("Given a custom edge, when creating the models, then it is kept")
    func edge() throws {
        let url = try #require(URL(string: "https://example.com/a"))

        #expect(DSImageBackgroundModel(url: url, scrimEdge: .top).scrimEdge == .top)
        #expect(DSVideoBackgroundModel(source: .url(url), scrimEdge: .all).scrimEdge == .all)
    }

    @Test("Given each Design System video, when resolving it, then the file exists", arguments: DSVideoAsset.allCases)
    func designSystemVideos(asset: DSVideoAsset) {
        #expect(DSVideoSource.designSystem(asset).url != nil)
    }

    @Test("Given a file in another bundle, when resolving its name, then it is found there")
    func bundleVideo() throws {
        let folder = FileManager.default.temporaryDirectory
            .appending(path: "\(UUID().uuidString).bundle")
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        defer {
            try? FileManager.default.removeItem(at: folder)
        }
        try Data().write(to: folder.appending(path: "intro.mov"))
        let bundle = try #require(Bundle(url: folder))

        let url = DSVideoSource.named("intro", bundle: bundle, fileExtension: "mov").url

        #expect(url?.lastPathComponent == "intro.mov")
    }

    @Test("Given a name that is in no bundle, when resolving it, then there is no URL")
    func missingVideo() {
        #expect(DSVideoSource.named("missing").url == nil)
    }

    @Test("Given several videos, when resolving them, then the order is kept")
    func videoList() {
        let source = DSVideoSource.designSystemFor([
            .drinks,
            .mandado
        ])

        #expect(source.urls.map(\.lastPathComponent) == ["drinks_video_3.mp4", "mandado_video_8.mp4"])
        #expect(DSVideoSource.designSystemFor([]).urls.isEmpty)
    }

    @Test(
        "Given a position in a playlist, when asking for the next one, then it follows the loop setting",
        arguments: [
            (3, true, 0, Int?.some(1)),
            (3, true, 2, Int?.some(0)),
            (3, false, 2, Int?.none),
            (1, true, 0, Int?.none)
        ]
    )
    func nextVideo(count: Int, loops: Bool, index: Int, expected: Int?) throws {
        let url = try #require(URL(string: "https://example.com/a"))
        let playlist = DSVideoPlaylist(urls: Array(repeating: url, count: count), loops: loops)

        #expect(playlist.index(after: index) == expected)
    }

    @Test(
        "Given a playback time, when checking the ending, then it leaves room for the crossfade",
        arguments: [
            (5.0, 10.0, false),
            (9.3, 10.0, true),
            (0.2, 1.0, false),
            (0.5, 1.0, true),
            (1.0, Double.nan, false)
        ]
    )
    func ending(time: Double, duration: Double, expected: Bool) {
        #expect(DSVideoPlaylist.isEnding(time: time, duration: duration, lead: 0.8) == expected)
    }
}
