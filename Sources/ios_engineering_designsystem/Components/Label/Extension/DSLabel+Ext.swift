//
//  DSLabel+Ext.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 25/12/26.
//

import SwiftUI

public extension DSLabel {

    /// Places the label on the tinted surface of its type.
    ///
    /// - Returns: A label with padding and background.
    func showBackground() -> DSLabel {
        var label = self
        label.showsBackground = true
        return label
    }
}
