//
//  AssetsTrackerApp.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 04.04.25.
//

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
