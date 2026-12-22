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
        #expect(video.scrimOpacity == DSOpacity.mediaScrim)
        #expect(video.scrimEdge == .bottom)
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

    @Test(
        "Given a video size, when reading its ratio, then it uses the displayed proportions",
        arguments: [
            (CGSize(width: 1920, height: 1080), 16.0 / 9.0),
            (CGSize(width: 1080, height: -1920), 1080.0 / 1920.0),
            (CGSize(width: -1080, height: 1920), 1080.0 / 1920.0)
        ]
    )
    func ratio(size: CGSize, expected: Double) throws {
        let ratio = try #require(DSVideoAspectRatio.ratio(of: size))

        #expect(abs(Double(ratio) - expected) < 0.0001)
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

    @Test("Given a zero height, when reading the ratio, then there is none")
    func zeroHeight() {
        #expect(DSVideoAspectRatio.ratio(of: CGSize(width: 10, height: 0)) == nil)
    }
}
