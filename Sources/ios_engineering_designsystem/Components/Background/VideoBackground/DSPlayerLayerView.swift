//
//  DSPlayerLayerView.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 23/12/26.
//

#if !os(macOS)

import AVFoundation
import SwiftUI

/// A view whose player layer follows its bounds.
final class DSPlayerLayerView: UIView {

    let playerLayer = AVPlayerLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        layer.addSublayer(playerLayer)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        playerLayer.frame = bounds
    }
}

#endif
