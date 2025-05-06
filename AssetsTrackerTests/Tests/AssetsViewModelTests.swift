//
//  AssetsViewModelTests.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

import Testing

@testable import AssetsTracker

struct AssetsViewModelTests {
    
    @Test("Fetching of Assets is successful")
    func fetchingAssets() async throws {
        // Given
        let viewModel = await AssetsViewModel(assetsRepository: AssetsRepositoryStub(assets: [Asset.fixture()]))
        
        // When
        await viewModel.fetchData()
        
        // Then
        #expect(await viewModel.filteredAssets == [Asset.fixture()])
    }
    
    @MainActor
    @Test("Assets are filtered after fetching by top 10 best strategy")
    func filteringAssetsByTop10Best() async throws {
        // Given
        let assets = [Asset.fixture(rank: 6),
                      Asset.fixture(rank: 10),
                      Asset.fixture(rank: 8),
                      Asset.fixture(rank: 2),
                      Asset.fixture(rank: 4)]
        
        let viewModel = AssetsViewModel(assetsRepository: AssetsRepositoryStub(assets: assets),
                                        selectedFilter: .topBest)
        
        // When
        await viewModel.fetchData()
        
        // Then
        #expect(viewModel.filteredAssets == [Asset.fixture(rank: 2),
                                             Asset.fixture(rank: 4),
                                             Asset.fixture(rank: 6),
                                             Asset.fixture(rank: 8),
                                             Asset.fixture(rank: 10)])
    }
    
    @MainActor
    @Test("Assets are filtered after fetching by top 10 worst strategy")
    func filteringAssetsByTop10Worst() async throws {
        // Given
        let assets = [Asset.fixture(rank: 6),
                      Asset.fixture(rank: 10),
                      Asset.fixture(rank: 8),
                      Asset.fixture(rank: 2),
                      Asset.fixture(rank: 4)]
        
        let viewModel = AssetsViewModel(assetsRepository: AssetsRepositoryStub(assets: assets),
                                        selectedFilter: .topWorst)
        
        // When
        await viewModel.fetchData()
        
        // Then
        #expect(viewModel.filteredAssets == [Asset.fixture(rank: 10),
                                             Asset.fixture(rank: 8),
                                             Asset.fixture(rank: 6),
                                             Asset.fixture(rank: 4),
                                             Asset.fixture(rank: 2)])
    }
}

