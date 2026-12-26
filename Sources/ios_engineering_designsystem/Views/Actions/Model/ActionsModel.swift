//
//  ActionsModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 26/12/26.
//

import SwiftUI

public struct ButtonAction {
    var title: LocalizedStringResource
    var leadingIconName: String? = nil
    var trailingIconName: String? = nil
    var type: DSButtonType = .primary
    var action: () -> Void = {}
    var isEnabled = true
    var accessibilityIdentifier: String? = nil
    
    public init(title: LocalizedStringResource) {
        self.title = title
    }
    
    public init(
        title: LocalizedStringResource,
        leadingIcon: String?,
        trailingIcon: String,
        type: DSButtonType,
        isEnabled: Bool = true,
        accessibilityIdentifier: String? = nil,
        action: @escaping () -> Void
    ) {
        self.isEnabled = isEnabled
        self.accessibilityIdentifier = accessibilityIdentifier
        self.title = title
        self.leadingIconName = leadingIcon
        self.trailingIconName = trailingIcon
        self.type = type
        self.action = action
    }
}

public struct ActionsModel {
    let actions: (ButtonAction, ButtonAction?, ButtonAction?)
    
    public init(actions: (ButtonAction, ButtonAction?, ButtonAction?)) {
        self.actions = actions
    }
}
