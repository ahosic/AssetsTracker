//
//  MainTabView.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 04.04.25.
//

import SwiftUI

struct MainTabView: View {
    
    let assetsRepository: AssetsRepository
    
    @StateObject
    var favoritesViewModel: FavoritesViewModel
    
    init(assetsRepository: AssetsRepository) {
        self.assetsRepository = assetsRepository
        _favoritesViewModel = StateObject(wrappedValue: FavoritesViewModel(assetsRepository: assetsRepository))
    }
    
    var body: some View {
        TabView {
            AssetsView(assetsRepository: assetsRepository, favoritesViewModel: favoritesViewModel)
                .tabItem {
                    Image(systemName: "bitcoinsign.circle")
                    Text("Assets")
                }
            
            FavoritesView(viewModel: favoritesViewModel)
                .tabItem {
                    Image(systemName: "star")
                    Text("Favorites")
                }
        }
    }
}

#Preview {
    let assetsRepository = RemoteAssetsRepository(networkController: NetworkController(),
                                                  assets: [.fixture()])
    MainTabView(assetsRepository: assetsRepository)
}
