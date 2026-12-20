//
//  CommonHeader.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

public struct DSCommonHeader: View {
    
    let model: DSCommonHeaderModel
    
    public init(model: DSCommonHeaderModel) {
        self.model = model
    }
    
    public var body: some View {
        VStack {
            DSText(model: .init(text: model.title, textType: .title))
            DSText(model: .init(text: model.subtitle, textType: .title2))
        }
    }
}

#Preview {
    DSCommonHeader(
        model: .init(
            title: LocalizedStringResource("Lorem example title"),
            subtitle: LocalizedStringResource("Loorem example subtitle text")
        )
    )
}
