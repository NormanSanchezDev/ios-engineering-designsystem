//
//  DSSheet.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

struct DSSheet<Content: View>: View {

    @Environment(\.dsTheme) private var theme

    @Environment(\.dismiss) private var dismiss

    private let model: DSSheetModel
    private let content: Content

    init(model: DSSheetModel, @ViewBuilder content: () -> Content) {
        self.model = model
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing16) {
            header

            ScrollView {
                content
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(DSSpacing.spacing16)
        #if os(macOS)
        .frame(minWidth: DSWidth.sheet, minHeight: DSHeight.carousel)
        #endif
        .presentationDetents(model.detents)
    }

    private var header: some View {
        HStack(spacing: DSSpacing.spacing12) {
            DSText(model: DSTextModel(text: model.title, textType: .title3))
                .frame(maxWidth: .infinity, alignment: .leading)

            DSIconButton(
                model: DSIconButtonModel(
                    systemImage: "xmark",
                    accessibilityLabel: model.closeLabel
                )
            ) {
                dismiss()
            }
        }
    }
}

#if DEBUG

private struct DSSheetPreviewContent: View {

    @State private var isShowing = false

    var body: some View {
        Button("Show sheet") {
            isShowing = true
        }
        .showDSSheet(
            isShowing: $isShowing,
            model: DSSheetModel(
                title: "A sheet with a long title that wraps",
                closeLabel: "Close"
            )
        ) {
            Text(verbatim: LoremGenerator().generate(numberOfWords: 200))
        }
    }
}

#Preview("Sheet · Interactive") {
    DSPreviewCanvas {
        DSSheetPreviewContent()
    }
}

#Preview("Sheet · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSSheetPreviewContent()
    }
    .dynamicTypeSize(.accessibility3)
    .preferredColorScheme(.dark)
}

#endif
