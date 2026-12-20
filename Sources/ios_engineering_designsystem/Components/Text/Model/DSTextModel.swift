//
//  DSTextModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

/// Defines a structure to create a DSText ~ Text
public struct DSTextModel {

    let text: LocalizedStringResource
    let textType: DSTextType
    
    public init(text: LocalizedStringResource, textType: DSTextType) {
        self.text = text
        self.textType = textType
    }
}
