//
//  DSPopover.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

struct DSPopoverView: View {
    
    @Environment(\.dsTheme) private var theme
    
    let title: LocalizedStringResource?
    let description: LocalizedStringResource
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let title {
                Text(title)
                    .font(.headline)
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)
            }
            
            Text(description)
                .font(.subheadline)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
                
        }
        .frame(maxWidth: 300, maxHeight: 120)
        .multilineTextAlignment(.leading)
        .padding()
        .frame(maxWidth: 300, alignment: .leading)
    }
}

public extension View {

    func showDSPopover(
        isShowing: Binding<Bool>,
        title: LocalizedStringResource? = nil,
        description: LocalizedStringResource,
        arrowEdge: Edge? = .top,
        attachmentAnchor: PopoverAttachmentAnchor = .rect(.bounds)
    ) -> some View {
        popover(isPresented: isShowing, attachmentAnchor: attachmentAnchor, arrowEdge: arrowEdge) {
            DSPopoverView(
                title: title,
                description: description
            )
            .presentationCompactAdaptation(.popover)
        }
    }
}

#if DEBUG

#Preview {
    DSPopoverView_Previews()
}

struct DSPopoverView_Previews: View {
    var body: some View {
        DSBackground {
            VStack(alignment: .center) {
                Button {
                    // do nothing
                } label: {
                    Text("Hello world")
                }
                .showDSPopover(
                    isShowing: .constant(true),
                    title: LocalizedStringResource(stringLiteral: LoremGenerator().generate(numberOfWords: 8)),
                    description: LocalizedStringResource(stringLiteral: LoremGenerator().generate(numberOfWords: 34))
                ).background {
                    
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

#endif
