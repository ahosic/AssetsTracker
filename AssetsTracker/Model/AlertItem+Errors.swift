//
//  AlertItem+Errors.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 07.04.25.
//

import SwiftUI

extension AlertItem {
    
    static let assetsLoadingFailed = AlertItem(
        title: "Loading assets failed",
        message: "Please try again later.",
        dismissButton: .default(Text("OK"))
    )
    
    static let favoritesLoadingFailed = AlertItem(
        title: "Loading favorites failed",
        message: "Please try again later.",
        dismissButton: .default(Text("OK"))
    )
    
    static let noAPIKeySet = AlertItem(
        title: "No API key set",
        message: "Please set your API key in the settings.",
        dismissButton: .default(Text("OK"))
    )
    
    static let savingAPIKeyFailed = AlertItem(
        title: "Saving API key failed",
        message: "Please try again later.",
        dismissButton: .default(Text("OK"))
    )
}
