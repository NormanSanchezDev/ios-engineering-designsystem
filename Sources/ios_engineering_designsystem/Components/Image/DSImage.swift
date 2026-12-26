//
//  DSImage.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// An image loaded from a URL, with loading and failure states.
///
/// ## Overview
///
/// Use `DSImage` for remote images. For bundled assets use SwiftUI `Image`.
/// Loading and caching follow `AsyncImage`: it has no configurable cache, so it is not
/// meant for long scrolling galleries.
///
/// ```swift
/// DSImage(
///     model: DSImageModel(
///         url: URL(string: "https://example.com/photo.jpg"),
///         type: .banner,
///         accessibilityLabel: "Product photo"
///     )
/// )
/// ```
///
/// ## Accessibility
///
/// With a label, VoiceOver reads it as an image. Without one, the image is decorative and hidden.
///
/// ## Platforms
///
/// Available on every supported platform.
public struct DSImage: View {

    @Environment(\.dsTheme) private var theme

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let model: DSImageModel

    /// Creates a remote image.
    ///
    /// - Parameter model: The URL, variant and accessibility label.
    public init(model: DSImageModel) {
        self.model = model
    }

    public var body: some View {
        theme.colors.surfaceVariant
            .aspectRatio(model.type.aspectRatio, contentMode: .fit)
            .overlay {
                if let sourceName = model.sourceName {
                    Image(ImageResource(name: sourceName, bundle: .module))
                        .resizable()
                        .scaledToFill()
                } else {
                    remoteImage
                }
            }
            .frame(maxWidth: model.type.width)
            .clipShape(.rect(cornerRadius: model.type.cornerRadius))
            .contentShape(.rect(cornerRadius: model.type.cornerRadius))
            .accessibilityElement()
            .accessibilityLabel(model.accessibilityLabel.map { Text($0) } ?? Text(verbatim: ""))
            .accessibilityAddTraits(.isImage)
            .accessibilityHidden(model.accessibilityLabel == nil)
    }

    private var transaction: Transaction {
        Transaction(animation: reduceMotion ? nil : DSAnimation.standard)
    }

    private var remoteImage: some View {
        AsyncImage(url: model.url, transaction: transaction) { phase in
            if let image = phase.image {
                image
                    .resizable()
                    .scaledToFill()
            } else if phase.error != nil || model.url == nil {
                Image(systemName: "photo")
                    .foregroundStyle(theme.colors.textSecondary)
            } else {
                ProgressView()
            }
        }
    }
}

#if DEBUG

#Preview("DSImage · Interactive") {
    @Previewable @State var address = "https://picsum.photos/640/360"
    DSPreviewCanvas {
        Picker("Source", selection: $address) {
            Text(verbatim: "Photo")
                .tag("https://picsum.photos/640/360")
            Text(verbatim: "Broken")
                .tag("https://invalid.invalid/missing.png")
        }
        .pickerStyle(.automatic)
        DSImage(model: DSImageModel(url: URL(string: address)))
        DSImage(model: DSImageModel(url: URL(string: address), type: .thumbnail))
        DSImage(model: DSImageModel(url: URL(string: address), type: .avatar))
    }
}

#Preview("DSImage · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSImage(
            model: DSImageModel(
                url: URL(string: "https://invalid.invalid/missing.png"),
                accessibilityLabel: "Missing photo"
            )
        )
    }
    .preferredColorScheme(.dark)
    .dynamicTypeSize(.accessibility3)
}

#endif
