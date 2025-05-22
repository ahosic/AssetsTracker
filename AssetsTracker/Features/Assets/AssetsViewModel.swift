//
//  AssetsViewModel.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 05.04.25.
//

import SwiftUI

@MainActor
final class AssetsViewModel: ObservableObject {
    
    @Published
    var selectedFilter: FilterStrategyType {
        didSet {
            Task {
                await fetchData()
            }
        }
    }
    
    @Published
    var alertItem: AlertItem?
    
    @Published
    private(set) var filteredAssets: [Asset]
    
    @Published
    private(set) var rate: Rate?
    
    @Published
    private(set) var isLoading: Bool = false
    
    private let assetsRepository: AssetsRepository
    
    init(assetsRepository: AssetsRepository, selectedFilter: FilterStrategyType = .topBest) {
        self.assetsRepository = assetsRepository
        self.selectedFilter = selectedFilter
        self.filteredAssets = []
    }
    
    func fetchData(forceRefresh: Bool = false) async {
        alertItem = nil
        isLoading = true
        
        do {
            let fetchedAssets = try await assetsRepository.fetchAssets(forceRefresh: forceRefresh)
            let fetchedRate = try await assetsRepository.fetchRate(id: .euro, forceRefresh: forceRefresh)
            
            self.rate = fetchedRate
            self.filteredAssets = applyFilter(on: fetchedAssets)
        } catch AssetsError.secretNotAvailable {
            alertItem = .noAPIKeySet
        } catch {
            alertItem = .assetsLoadingFailed
        }
        
        isLoading = false
    }
    
    private func applyFilter(on assets: [Asset]) -> [Asset] {
        let strategy = FilterStrategyFactory.makeFilterStrategy(selectedFilter)
        return strategy.filter(assets)
    }
}
