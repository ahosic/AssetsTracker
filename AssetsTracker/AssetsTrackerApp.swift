//
//  AssetsTrackerApp.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 04.04.25.
//

import SwiftUI

@main
struct AssetsTrackerApp: App {
    
    static let environment: Environment = .development
    
    private let networkController: NetworkControllerProtocol
    private let assetsRepository: AssetsRepository
    
    init() {
        networkController = NetworkController()
        assetsRepository = RemoteAssetsRepository(networkController: networkController)
        
        // Fix transparent tab bar
        let appearance = UITabBarAppearance()
        appearance.configureWithDefaultBackground()
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some Scene {
        WindowGroup {
            MainTabView(assetsRepository: assetsRepository)
        }
    }
}
