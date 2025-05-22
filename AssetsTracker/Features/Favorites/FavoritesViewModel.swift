//
//  FavoritesViewModel.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 07.04.25.
//

import SwiftUI

@MainActor
final class FavoritesViewModel: ObservableObject {
    
    static let userDefaultsKey = "favorites"
    
    @Published
    var alertItem: AlertItem?
    
    @Published
    private(set) var favorites: [Asset] = []
    
    @Published
    private(set) var rate: Rate?
    
    @Published
    private(set) var isLoading = false
    
    private let userDefaults: UserDefaults
    private let assetsRepository: AssetsRepository
    
    init(assetsRepository: AssetsRepository, userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        self.assetsRepository = assetsRepository
    }
    
    func loadData() async {
        defer {
            isLoading = false
        }
        
        alertItem = nil
        isLoading = true
        
        do {
            let favoriteIds = loadFavoriteIds()
            
            guard !favoriteIds.isEmpty else {
                return
            }
            
            let assets = try await assetsRepository.fetchAssets(forceRefresh: false)
            let rate = try await assetsRepository.fetchRate(id: .euro, forceRefresh: false)
            
            self.rate = rate
            
            let favoriteAssets = assets.filter { favoriteIds.contains($0.id) }
            self.favorites = favoriteAssets
        } catch AssetsError.secretNotAvailable {
            alertItem = .noAPIKeySet
        } catch {
            alertItem = .favoritesLoadingFailed
        }
    }
    
    func isFavorite(_ asset: Asset) -> Bool {
        return favorites.contains(asset)
    }
    
    func toggleFavorite(for asset: Asset) {
        if isFavorite(asset) {
            favorites.removeAll { $0.id == asset.id }
        } else {
            favorites.append(asset)
        }
        
        saveFavorites()
    }
    
    private func saveFavorites() {
        let ids = Set(favorites.map(\.id))
        userDefaults.set(Array(ids), forKey: Self.userDefaultsKey)
    }
    
    private func loadFavoriteIds() -> Set<String> {
        let ids = userDefaults.array(forKey: Self.userDefaultsKey) as? [String] ?? []
        return Set(ids)
    }
}
