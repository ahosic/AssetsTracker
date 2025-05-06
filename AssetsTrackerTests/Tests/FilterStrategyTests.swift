//
//  FilterStrategyTests.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

import Testing

@testable import AssetsTracker

struct FilterStrategyTests {
    
    @Test("Filter and sort top 10 best assets")
    func filterAndSortTop3BestAssets() {
        // Given
        let assets = [Asset.fixture(rank: 6),
                      Asset.fixture(rank: 10),
                      Asset.fixture(rank: 8),
                      Asset.fixture(rank: 2),
                      Asset.fixture(rank: 4),
                      Asset.fixture(rank: 1),
                      Asset.fixture(rank: 100),
                      Asset.fixture(rank: 9),
                      Asset.fixture(rank: 5),
                      Asset.fixture(rank: 7),
                      Asset.fixture(rank: 3),
                      Asset.fixture(rank: 11)]
        
        let strategy = FilterStrategyFactory.makeFilterStrategy(.topBest)
        
        // When
        let filteredAssets = strategy.filter(assets)
        
        // Then
        #expect(filteredAssets == [Asset.fixture(rank: 1),
                                   Asset.fixture(rank: 2),
                                   Asset.fixture(rank: 3),
                                   Asset.fixture(rank: 4),
                                   Asset.fixture(rank: 5),
                                   Asset.fixture(rank: 6),
                                   Asset.fixture(rank: 7),
                                   Asset.fixture(rank: 8),
                                   Asset.fixture(rank: 9),
                                   Asset.fixture(rank: 10)])
        
    }
    
    @Test("Filter and sort top 10 worst assets")
    func filterAndSortTop3WorstAssets() {
        // Given
        let assets = [Asset.fixture(rank: 6),
                      Asset.fixture(rank: 10),
                      Asset.fixture(rank: 8),
                      Asset.fixture(rank: 2),
                      Asset.fixture(rank: 4),
                      Asset.fixture(rank: 1),
                      Asset.fixture(rank: 100),
                      Asset.fixture(rank: 9),
                      Asset.fixture(rank: 5),
                      Asset.fixture(rank: 7),
                      Asset.fixture(rank: 3),
                      Asset.fixture(rank: 11)]
        
        let strategy = FilterStrategyFactory.makeFilterStrategy(.topWorst)
        
        // When
        let filteredAssets = strategy.filter(assets)
        
        // Then
        #expect(filteredAssets == [Asset.fixture(rank: 100),
                                   Asset.fixture(rank: 11),
                                   Asset.fixture(rank: 10),
                                   Asset.fixture(rank: 9),
                                   Asset.fixture(rank: 8),
                                   Asset.fixture(rank: 7),
                                   Asset.fixture(rank: 6),
                                   Asset.fixture(rank: 5),
                                   Asset.fixture(rank: 4),
                                   Asset.fixture(rank: 3)])
    }
}
