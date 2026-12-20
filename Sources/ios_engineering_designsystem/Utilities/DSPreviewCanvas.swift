//
//  DSPreviewCanvas.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 19/12/26.
//

import SwiftUI

#if DEBUG

/// A full width, scrollable surface where previews exercise components.
internal struct DSPreviewCanvas<Content: View>: View {

    @Environment(\.dsTheme) private var theme

    private let showsBackdrop: Bool
    private let content: Content

    init(showsBackdrop: Bool = false, @ViewBuilder content: () -> Content) {
        self.showsBackdrop = showsBackdrop
        self.content = content()
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DSSpacing.spacing16) {
                content
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(DSSpacing.spacing16)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            backdrop
        }
    }

    @ViewBuilder
    private var backdrop: some View {
        if showsBackdrop {
            LinearGradient(
                colors: [
                    theme.colors.gradientStart,
                    theme.colors.background,
                    theme.colors.gradientEnd
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        } else {
            theme.colors.background
        }
    }
}

#endif
