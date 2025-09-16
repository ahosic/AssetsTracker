//
//  AssetsTrackerApp.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 04.04.25.
//

import Sentry

import SwiftUI

@main
struct AssetsTrackerApp: App {
        
    private let networkController: NetworkControllerProtocol
    private let assetsRepository: AssetsRepository
    private let secretsManager: SecretsManager
    
    init() {
        secretsManager = SecretsManager()
        networkController = NetworkController()
        assetsRepository = RemoteAssetsRepository(secretsManager: secretsManager,
                                                  networkController: networkController)
        
        SentrySDK.start { options in
            options.dsn = "https://8551b39c0e8f9cda292d4b0597993553@o4509871059566592.ingest.de.sentry.io/4509871061336144"
            options.debug = true // Enabling debug when first installing is always helpful
            
            // Adds IP for users.
            // For more information, visit: https://docs.sentry.io/platforms/apple/data-management/data-collected/
            options.sendDefaultPii = true
        }
        
        // Fix transparent tab bar
        let appearance = UITabBarAppearance()
        appearance.configureWithDefaultBackground()
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some Scene {
        WindowGroup {
            MainTabView(assetsRepository: assetsRepository)
                .environment(secretsManager)
        }
    }
}
