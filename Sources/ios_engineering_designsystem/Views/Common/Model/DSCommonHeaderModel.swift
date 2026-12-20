//
//  CommonHeaderModel.swift
//  ios-engineering-designsystem
//
//  Created by Norman Sánchez on 20/12/26.
//


import SwiftUI

public struct DSCommonHeaderModel {
    let title: LocalizedStringResource
    let subtitle: LocalizedStringResource
    
    public init(title: LocalizedStringResource, subtitle: LocalizedStringResource) {
        self.title = title
        self.subtitle = subtitle
    }
}
