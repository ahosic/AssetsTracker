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
}
