//
//  ActionsView.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 26/12/26.
//

import SwiftUI

/// The buttons of a screen or dialog. Buttons shown together always have the same width.
public struct ActionsView: View {
    private var model: ActionsModel
    
    public init(model: ActionsModel) {
        self.model = model
    }
    
    /// The main button keeps the primary look, unless its action removes data.
    private var primaryModel: DSButtonModel {
        let button = model.actions.0
        return DSButtonModel(
            title: button.title,
            type: button.type == .destructive ? .destructive : .primary,
            systemImage: button.leadingIconName
        )
    }

    public var body: some View {
        let primaryButton = model.actions.0
        let secondaryButton = model.actions.1
        let tertiaryButton = model.actions.2
        
        if secondaryButton != nil && tertiaryButton != nil {
            VStack {
                DSButton(model: .init(title: tertiaryButton!.title, type: .tertiary)) {
                    tertiaryButton!.action()
                }
                .disabled(!tertiaryButton!.isEnabled)
                .accessibilityIdentifier(tertiaryButton!.accessibilityIdentifier ?? "")
                DSButton(model: .init(title: secondaryButton!.title, type: .secondary)) {
                    secondaryButton!.action()
                }
                .disabled(!secondaryButton!.isEnabled)
                .accessibilityIdentifier(secondaryButton!.accessibilityIdentifier ?? "")
                DSButton(model: .init(title: primaryButton.title, type: .primary)) {
                    primaryButton.action()
                }
                .disabled(!primaryButton.isEnabled)
                .accessibilityIdentifier(primaryButton.accessibilityIdentifier ?? "")
            }
            .buttonSizing(.flexible)
        }
        if secondaryButton != nil  && tertiaryButton == nil {
            HStack {
                DSButton(model: .init(title: secondaryButton!.title, type: .secondary, systemImage: secondaryButton!.leadingIconName)) {
                    secondaryButton!.action()
                }
                .disabled(!secondaryButton!.isEnabled)
                .accessibilityIdentifier(secondaryButton!.accessibilityIdentifier ?? "")
                DSButton(model: primaryModel) {
                    primaryButton.action()
                }
                .disabled(!primaryButton.isEnabled)
                .accessibilityIdentifier(primaryButton.accessibilityIdentifier ?? "")
            }
            .buttonSizing(.flexible)
        }
        if secondaryButton == nil && tertiaryButton == nil {
            DSButton(model: primaryModel) {
                primaryButton.action()
            }
            .disabled(!primaryButton.isEnabled)
            .accessibilityIdentifier(primaryButton.accessibilityIdentifier ?? "")
        }
    }
}

#if DEBUG
#Preview {
    ActionsView(model: .init(actions: (
        ButtonAction(
            title: LocalizedStringResource(
                stringLiteral: LoremGenerator().generate(numberOfWords: 3)
            ),
            leadingIcon: "house",
            trailingIcon: "chevron.right",
            type: .primary,
            action: {
                
            }
        ),
        ButtonAction(
            title: LocalizedStringResource(
                stringLiteral: LoremGenerator().generate(numberOfWords: 3)
            ),
            leadingIcon: "house",
            trailingIcon: "chevron.right",
            type: .primary,
            action: {
                
            }
        ),
        ButtonAction(title: LocalizedStringResource(stringLiteral: LoremGenerator().generate(numberOfWords: 2)), leadingIcon: "mappin", trailingIcon: "chevron.right", type: .tertiary, action: {
            
        })
    )))
}
#endif
