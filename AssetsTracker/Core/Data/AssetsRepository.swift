//
//  AssetsRepository.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

protocol AssetsRepository {
    
    func fetchAssets(forceRefresh: Bool) async throws -> [Asset]
    func fetchRate(id: CurrencyId, forceRefresh: Bool) async throws -> Rate?
}

final actor RemoteAssetsRepository: AssetsRepository {
    
    private(set) var assets: [Asset]
    private(set) var rate: Rate?
    
    private var fetchAssetsTask: Task<AssetsResponse, Error>?
    private var fetchRatesTask: Task<SingleRateResponse, Error>?
    
    private let secretsManager: SecretsManager
    private let networkController: NetworkControllerProtocol
    private let defaultMaxAttempts = 3
    
    init(secretsManager: SecretsManager, networkController: NetworkControllerProtocol, assets: [Asset] = []) {
        self.secretsManager = secretsManager
        self.networkController = networkController
        self.assets = assets
    }
    
    func fetchAssets(forceRefresh: Bool = false) async throws -> [Asset] {
        defer {
            self.fetchAssetsTask = nil
        }
        
        if !assets.isEmpty && !forceRefresh {
            return assets
        }
        
        if let existingTask = fetchAssetsTask {
            return try await existingTask.value.data
        }
        
        let newFetchAssetsTask: Task<AssetsResponse, Error> = Task {
            let apiKey = try await retrieveApiKey()
            return try await networkController.fetchWithRetry(.getAssets(apiKey: apiKey), maxAttempts: defaultMaxAttempts)
        }
        
        fetchAssetsTask = newFetchAssetsTask
        
        let response = try await newFetchAssetsTask.value
        self.assets = response.data
        
        return response.data
    }
    
    func fetchRate(id: CurrencyId, forceRefresh: Bool = false) async throws -> Rate? {
        defer {
            self.fetchRatesTask = nil
        }
        
        if let rate, !forceRefresh {
            return rate
        }
        
        if let existingTask = fetchRatesTask {
            return try await existingTask.value.data
        }
        
        let newFetchRatesTask: Task<SingleRateResponse, Error> = Task {
            let apiKey = try await retrieveApiKey()
            return try await networkController.fetchWithRetry(.getRate(id: id.rawValue, apiKey: apiKey), maxAttempts: defaultMaxAttempts)
        }
        
        fetchRatesTask = newFetchRatesTask
        
        let response = try await newFetchRatesTask.value
        let rate = response.data
        self.rate = rate
        
        return rate
    }
    
    private func retrieveApiKey() async throws -> String {
        guard let apiKey = await secretsManager[.coinCapApiKey] else {
            throw AssetsError.secretNotAvailable
        }
        
        return apiKey
    }
}
