//
//  FavoritesView.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 04.04.25.
//

import SwiftUI

struct FavoritesView: View {
    
    @ObservedObject
    var viewModel: FavoritesViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                List {
                    ForEach(viewModel.favorites) { asset in
                        NavigationLink(value: asset) {
                            FavoriteListItem(asset: asset, price: Price(priceUsd: asset.marketCapUsd, rate: viewModel.rate))
                                .swipeActions(edge: .trailing) {
                                    Button(role: .destructive) {
                                        viewModel.toggleFavorite(for: asset)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                        }
                    }
                }
                .listStyle(.plain)
                .navigationTitle("Favorites")
                .navigationDestination(for: Asset.self) { asset in
                    AssetDetailsView(asset: asset, rate: .fixture())
                        .navigationBarTitleDisplayMode(.inline)
                }
                
                if viewModel.isLoading {
                    ProgressView("Loading Favorites…")
                        .tint(.black)
                }
            }
            .task {
                await viewModel.loadData()
            }
            .alert(item: $viewModel.alertItem) { item in
                Alert(title: Text(item.title), message: Text(item.message), dismissButton: item.dismissButton)
            }
        }
    }
}

#Preview {
    let assetsRepository = RemoteAssetsRepository(secretsManager: .fixture(),
                                                  networkController: NetworkController(),
                                                  assets: [.fixture()])
    let favoritesStore = FavoritesViewModel(assetsRepository: assetsRepository)
    
    FavoritesView(viewModel: favoritesStore)
}


