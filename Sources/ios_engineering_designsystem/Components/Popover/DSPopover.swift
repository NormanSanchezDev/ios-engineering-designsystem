//
//  DSPopover.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//

import SwiftUI

struct DSPopover: View {

    @Environment(\.dsTheme) private var theme

    let title: LocalizedStringResource?
    let description: LocalizedStringResource

    var body: some View {
        VStack(alignment: .leading, spacing: DSSpacing.spacing8) {
            if let title {
                Text(title)
                    .font(theme.typography.title)
                    .foregroundStyle(theme.colors.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)
            }

            Text(description)
                .font(theme.typography.label)
                .foregroundStyle(theme.colors.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .multilineTextAlignment(.leading)
        .padding(DSSpacing.spacing16)
        .frame(maxWidth: DSWidth.popover, alignment: .leading)
    }
}

#if DEBUG

private struct DSPopoverPreviewContent: View {

    @State private var showsTitled = false
    @State private var showsUntitled = false

    var body: some View {
        Button("With title") {
            showsTitled = true
        }
        .showDSPopover(
            isShowing: $showsTitled,
            title: "Title",
            description: "A longer description that wraps over several lines to check the maximum width."
        )

        Button("Without title") {
            showsUntitled = true
        }
        .showDSPopover(
            isShowing: $showsUntitled,
            description: "Only a description."
        )
    }
}

#Preview("Popover · Interactive") {
    DSPreviewCanvas {
        DSPopoverPreviewContent()
    }
}

#Preview("Popover · Dark · Accessibility size") {
    DSPreviewCanvas {
        DSPopoverPreviewContent()
    }
    .dynamicTypeSize(.accessibility3)
    .preferredColorScheme(.dark)
}

#endif
