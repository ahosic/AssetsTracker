//
//  RemoteAssetsRepositoryTests.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

import Testing

@testable import AssetsTracker

struct RemoteAssetsRepositoryTests {
    
    @Test("Fetching assets is successful")
    func fetchingAssetsIsSuccessful() async throws {
        // Given
        let repository = RemoteAssetsRepository(networkController: NetworkControllerStub(responseData: AssetsResponse.fixture()))
        
        // When
        let assets = try await repository.fetchAssets()
        
        // Then
        #expect(assets.isEmpty == false)
        #expect(assets == AssetsResponse.fixture().data)
    }
    
    @Test("Fetching assets stores assets in repository")
    func fetchingAssetsStoresAssetsInRepository() async throws {
        // Given
        let repository = RemoteAssetsRepository(networkController: NetworkControllerStub(responseData: AssetsResponse.fixture()))
        
        // When
        _ = try await repository.fetchAssets()
        
        // Then
        #expect(await repository.assets.isEmpty == false)
        #expect(await repository.assets == AssetsResponse.fixture().data)
    }
    
    @Test("Fetching assets locally when they have been already loaded")
    func fetchingAssetsLocallyWhenTheyHaveBeenAlreadyLoaded() async throws {
        // Given
        let networkStub = NetworkControllerStub(responseData: AssetsResponse.fixture())
        let repository = RemoteAssetsRepository(networkController: networkStub)
        _ = try await repository.fetchAssets() // Prefetching
        
        // When
        let assets = try await repository.fetchAssets()
        
        // Then
        #expect(assets.isEmpty == false)
        #expect(networkStub.callCount == 1)
    }
    
    @Test("Fetching assets from remote forcefully")
    func fetchingAssetsFromRemoteForcefully() async throws {
        // Given
        let networkStub = NetworkControllerStub(responseData: AssetsResponse.fixture())
        let repository = RemoteAssetsRepository(networkController: networkStub)
        _ = try await repository.fetchAssets() // Prefetching
        
        // When
        let assets = try await repository.fetchAssets(forceRefresh: true)
        
        // Then
        #expect(assets.isEmpty == false)
        #expect(networkStub.callCount == 2)
    }
    
    @Test("Fetching rates is successful")
    func fetchingRatesIsSuccessful() async throws {
        // Given
        let repository = RemoteAssetsRepository(networkController: NetworkControllerStub(responseData: SingleRateResponse.fixture(data: .fixture(id: "euro"))))
        
        // When
        let rate = try await repository.fetchRate(id: .euro)
        
        // Then
        #expect(rate == .fixture(id: "euro"))
    }
    
    @Test("Fetching rates stores rates in repository")
    func fetchingRatesStoresRatesInRepository() async throws {
        // Given
        let repository = RemoteAssetsRepository(networkController: NetworkControllerStub(responseData: SingleRateResponse.fixture(data: .fixture(id: "euro"))))
        
        // When
        _ = try await repository.fetchRate(id: .euro)
        
        // Then
        #expect(await repository.rate == .fixture(id: "euro"))
    }
    
    @Test("Fetching rates locally when they have been already loaded")
    func fetchingRatesLocallyWhenTheyHaveBeenAlreadyLoaded() async throws {
        // Given
        let networkStub = NetworkControllerStub(responseData: SingleRateResponse.fixture())
        let repository = RemoteAssetsRepository(networkController: networkStub)
        _ = try await repository.fetchRate(id: .euro) // Prefetching
        
        // When
        let rate = try await repository.fetchRate(id: .euro)
        
        // Then
        #expect(rate != nil)
        #expect(networkStub.callCount == 1)
    }
    
    @Test("Fetching rates from remote forcefully")
    func fetchingRatesFromRemoteForcefully() async throws {
        // Given
        let networkStub = NetworkControllerStub(responseData: SingleRateResponse.fixture())
        let repository = RemoteAssetsRepository(networkController: networkStub)
        _ = try await repository.fetchRate(id: .euro) // Prefetching
        
        // When
        let rate = try await repository.fetchRate(id: .euro, forceRefresh: true)
        
        // Then
        #expect(rate != nil)
        #expect(networkStub.callCount == 2)
    }
    
    @Test("Fetching assets happens only once")
    func fetchingAssetsHappensOnlyOnce() async throws {
        // Given
        let networkStub = NetworkControllerStub(responseData: AssetsResponse.fixture())
        let repository = RemoteAssetsRepository(networkController: networkStub)
        
        // When
        async let request1 = repository.fetchAssets()
        async let request2 = repository.fetchAssets()
        
        let data1 = try await request1
        let data2 = try await request2
        
        // Then
        #expect(data1 == data2)
        #expect(networkStub.callCount == 1)
    }
    
    @Test("Fetching rates happens only once")
    func fetchingRatesHappensOnlyOnce() async throws {
        // Given
        let networkStub = NetworkControllerStub(responseData: SingleRateResponse.fixture())
        let repository = RemoteAssetsRepository(networkController: networkStub)
        
        // When
        async let request1 = repository.fetchRate(id: .euro)
        async let request2 = repository.fetchRate(id: .euro)
        
        let data1 = try await request1
        let data2 = try await request2
        
        // Then
        #expect(data1 == data2)
        #expect(networkStub.callCount == 1)
    }
}


