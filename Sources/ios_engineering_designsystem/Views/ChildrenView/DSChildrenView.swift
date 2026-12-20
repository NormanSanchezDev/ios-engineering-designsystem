//
//  ChildrenView.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

public struct DSChildrenView<Content: View>: View {
    
    let commonHeader: DSCommonHeaderModel?
    let content: Content
    
    public init(commonHeader: DSCommonHeaderModel? = nil, @ViewBuilder content: @escaping () -> Content) {
        self.content = content()
        self.commonHeader = commonHeader
    }
    public var body: some View {
        ScrollView(.vertical) {
            VStack(alignment: .leading) {
                if let commonHeader {
                    DSCommonHeader(model: commonHeader)
                    content
                        .padding(.top, 16)
                } else {
                    content
                }
            }
        }
        .padding(.top, 16)
        .frame(maxWidth: .infinity)
    }
}


#if DEBUG
#Preview {
    DSChildrenView(
        commonHeader: .init(
            title: LocalizedStringResource("Hi this is a title"),
            subtitle: LocalizedStringResource("This ios a subtitle")
        )
    ) {
        Text(LoremGenerator().generate(numberOfWords: 49))
    }
}
#endif
