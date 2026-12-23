//
//  DSDialog.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

struct DSDialog: View {

    @Environment(\.dsTheme) private var theme

    let model: DSDialogModel
    let onPrimary: () -> Void
    let onSecondary: () -> Void

    var body: some View {
        ViewThatFits(in: .vertical) {
            card

            ScrollView {
                card
            }
        }
        .padding(DSSpacing.spacing24)
    }

    private var card: some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing16) {
            DSText(model: DSTextModel(text: model.title, textType: .title3))

            if let message = model.message {
                DSText(model: DSTextModel(text: message, textType: .body))
            }

            VStack(spacing: DSSpacing.spacing8) {
                DSButton(model: model.primaryButton, action: onPrimary)

                if let secondaryButton = model.secondaryButton {
                    DSButton(model: secondaryButton, action: onSecondary)
                }
            }
            .frame(maxWidth: .infinity)
        }
        .padding(DSSpacing.spacing24)
        .frame(maxWidth: DSWidth.dialog, alignment: .leading)
        .background(theme.colors.surfaceElevated, in: .rect(cornerRadius: DSRadius.radius12))
        .overlay {
            RoundedRectangle(cornerRadius: DSRadius.radius12)
                .strokeBorder(theme.colors.separator, lineWidth: DSShapes.borderWidth)
        }
    }
}

#if DEBUG

private struct DSDialogPreviewContent: View {

    @State private var showsTwoActions = false
    @State private var showsOneAction = false
    @State private var lastTapped = "Nothing yet"

    var body: some View {
        VStack(spacing: DSSpacing.spacing16) {
            Text(verbatim: "Last tapped: \(lastTapped)")

            Button("Two actions") {
                showsTwoActions = true
            }

            Button("One action") {
                showsOneAction = true
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .showDSDialog(
            isShowing: $showsTwoActions,
            model: DSDialogModel(
                title: "Delete the file?",
                message: "This cannot be undone.",
                primaryButton: DSButtonModel(title: "Delete", type: .destructive),
                secondaryButton: DSButtonModel(title: "Cancel", type: .secondary)
            ),
            onPrimary: {
                lastTapped = "Delete"
            },
            onSecondary: {
                lastTapped = "Cancel"
            }
        )
        .showDSDialog(
            isShowing: $showsOneAction,
            model: DSDialogModel(
                title: "Saved",
                message: "Your changes are safe.",
                primaryButton: DSButtonModel(title: "OK")
            )
        )
        .frame(height: DSHeight.carousel)
    }
}

#Preview("Dialog · Interactive") {
    DSPreviewCanvas {
        DSDialogPreviewContent()
    }
}

#Preview("Dialog · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSDialogPreviewContent()
    }
    .dynamicTypeSize(.accessibility3)
    .preferredColorScheme(.dark)
}

#endif
