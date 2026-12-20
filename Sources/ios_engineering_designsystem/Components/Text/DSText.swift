//
//  TextView.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

public struct DSText: View {
    
    let model: DSTextModel
    
    public init(model: DSTextModel) {
        self.model = model
    }
    
    public var body: some View {
        Text(model.text)
            .fontWeight(resolveWeightBy(.caption))
    }
    
    private func resolveWeightBy(_ type: DSTextType) -> Font.Weight {
        switch type {
        case .title:
            return .bold
        case .title2:
            return .bold
        case .title3:
            return .bold
        case .body:
            return .regular
            
        case .caption, .footnote, .overline:
            return .light
        }
    }
}
