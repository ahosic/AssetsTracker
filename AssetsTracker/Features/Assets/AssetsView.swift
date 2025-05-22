//
//  AssetsView.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 04.04.25.
//

import SwiftUI

struct AssetsView: View {
    
    @StateObject
    private var viewModel: AssetsViewModel
    
    @ObservedObject
    var favoritesViewModel: FavoritesViewModel
    
    init(assetsRepository: AssetsRepository, favoritesViewModel: FavoritesViewModel) {
        _favoritesViewModel = ObservedObject(wrappedValue: favoritesViewModel)
        _viewModel = StateObject(wrappedValue: AssetsViewModel(assetsRepository: assetsRepository))
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack(alignment: .leading) {
                    AssetsFilterPicker(selectedFilter: $viewModel.selectedFilter)
                        .padding(16)
                    
                    List {
                        ForEach(viewModel.filteredAssets) { asset in
                            NavigationLink(value: asset) {
                                AssetListItem(asset: asset, price: Price(priceUsd: asset.priceUsd, rate: viewModel.rate))
                            }
                        }
                    }
                    .listStyle(PlainListStyle())
                    .navigationDestination(for: Asset.self) { asset in
                        AssetDetailsView(asset: asset, rate: viewModel.rate)
                            .navigationBarTitleDisplayMode(.inline)
                            .toolbar {
                                ToolbarItem(placement: .topBarTrailing) {
                                    Button(
                                        action: {
                                            favoritesViewModel.toggleFavorite(for: asset)
                                        },
                                        label: {
                                            if favoritesViewModel.isFavorite(asset) {
                                                Image(systemName: "star.fill")
                                            } else {
                                                Image(systemName: "star")
                                            }
                                        }
                                    )
                                }
                            }
                    }
                    .refreshable {
                        await loadData(forceRefresh: true)
                    }
                }
                .navigationTitle("Assets")
                
                if viewModel.isLoading {
                    ProgressView("Loading Assets…")
                        .tint(.black)
                }
            }
            .task {
                await loadData()
            }
            .alert(item: $viewModel.alertItem) { item in
                Alert(title: Text(item.title), message: Text(item.message), dismissButton: item.dismissButton)
            }
        }
    }
    
    private func loadData(forceRefresh: Bool = false) async {
        await viewModel.fetchData(forceRefresh: forceRefresh)
    }
}

#Preview {
    let assetsRepository = RemoteAssetsRepository(secretsManager: .fixture(),
                                                  networkController: NetworkController(),
                                                  assets: [.fixture()])
    let favoritesViewModel = FavoritesViewModel(assetsRepository: assetsRepository)
    
    AssetsView(assetsRepository: assetsRepository,
               favoritesViewModel: favoritesViewModel)
}
