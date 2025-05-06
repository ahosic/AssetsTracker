//
//  FavoritesViewModelTests.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 07.04.25.
//

import Foundation
import Testing

@testable import AssetsTracker


struct FavoritesViewModelTests {
    
    @MainActor
    @Test("Add asset to favorites is successful")
    func addAssetToFavoritesIsSuccessful() async {
        // Given
        let favoritesViewModel = FavoritesViewModel(assetsRepository: AssetsRepositoryStub(), userDefaults: makeUserDefaults())
        
        // When
        favoritesViewModel.toggleFavorite(for: .fixture())
        
        // Then
        #expect(favoritesViewModel.favorites == [.fixture()])
    }
    
    @MainActor
    @Test("Remove assets from favorites is successful")
    func removeAssetsFromFavoritesIsSuccessful() {
        // Given
        let favoritesViewModel = FavoritesViewModel(assetsRepository: AssetsRepositoryStub(), userDefaults: makeUserDefaults())
        favoritesViewModel.toggleFavorite(for: .fixture()) // Add
        
        // When
        favoritesViewModel.toggleFavorite(for: .fixture()) // Remove
        
        // Then
        #expect(favoritesViewModel.favorites.isEmpty)
    }
    
    @MainActor
    @Test("Favorites are saved to UserDefaults after change")
    func favoritesAreSavedToUserDefaultsAfterChange() {
        // Given
        let userDefaults = makeUserDefaults()
        let favoritesViewModel = FavoritesViewModel(assetsRepository: AssetsRepositoryStub(), userDefaults: userDefaults)
        
        // When
        favoritesViewModel.toggleFavorite(for: .fixture(id: "litecoin"))
        let storedArray = userDefaults.array(forKey: FavoritesViewModel.userDefaultsKey) as? [String]
        
        // Then
        #expect(storedArray == ["litecoin"])
    }
    
    @MainActor
    @Test("Favorites are loaded from UserDefaults and Repository")
    func favoritesAreLoadedFromUserDefaultsAndRepository() async {
        // Given
        let userDefaults = makeUserDefaults()
        userDefaults.set(["bitcoin", "litecoin"], forKey: FavoritesViewModel.userDefaultsKey)
        let favoritesViewModel = FavoritesViewModel(assetsRepository: AssetsRepositoryStub(assets: [.fixture(id: "bitcoin"), .fixture(id: "litecoin")]),
                                                    userDefaults: userDefaults)
        
        // When
        await favoritesViewModel.loadData()
        
        // Then
        #expect(favoritesViewModel.favorites.count == 2)
    }
    
    private func makeUserDefaults() -> UserDefaults {
        let userDefaults = UserDefaults(suiteName: #file)!
        userDefaults.removePersistentDomain(forName: #file)
        return userDefaults
    }
}
