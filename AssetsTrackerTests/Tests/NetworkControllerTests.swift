//
//  NetworkControllerTests.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 05.04.25.
//

import Foundation
import Testing

@testable import AssetsTracker

final class NetworkControllerTests {
    
    @Test("Get multiple assets")
    func getMultipleAssets() async throws {
        // Given
        let session = URLSessionStub()
        session.responseData = try TestResource.multipleAssetsResponse
        
        let networkController = NetworkController(urlSession: session)
        
        // When
        let response: AssetsResponse = try await networkController.fetchWithRetry(.getAssets(apiKey: ""))
        let assets = response.data
        
        // Then
        #expect(assets.count == 5)
    }
    
    @Test("Data equality after decoding")
    func getSingleAssetAndDecodeSuccessfully() async throws {
        // Given
        let session = URLSessionStub()
        session.responseData = try TestResource.singleAssetResponse
        
        let networkController = NetworkController(urlSession: session)
        
        // When
        let response: AssetsResponse = try await networkController.fetchWithRetry(.getAssets(apiKey: ""))
        
        // Then
        let expectedResponse = AssetsResponse(data: [
            Asset(id: "bitcoin",
                  name: "Bitcoin",
                  symbol: "BTC",
                  changePercent24Hr: Decimal(string: "-1.1826621166945931")!,
                  priceUsd: Decimal(string: "82952.3365400451019533")!,
                  marketCapUsd: Decimal(string: "1646366387780.3811246461127021")!,
                  rank: 1)
        ])
        
        #expect(response == expectedResponse)
    }
    
    @Test("Retry request for 3 times until success")
    func retryRequestForThreeTimesUntilSuccess() async throws {
        // Given
        let session = URLSessionStub()
        session.responseData = try TestResource.singleAssetResponse
        session.numberOfRetriesUntilSuccess = 3
        
        let networkController = NetworkController(urlSession: session)
        
        // When
        let response: AssetsResponse = try await networkController.fetchWithRetry(.getAssets(apiKey: ""), maxAttempts: 3)
        
        // Then
        let expectedResponse = AssetsResponse(data: [
            Asset(id: "bitcoin",
                  name: "Bitcoin",
                  symbol: "BTC",
                  changePercent24Hr: Decimal(string: "-1.1826621166945931")!,
                  priceUsd: Decimal(string: "82952.3365400451019533")!,
                  marketCapUsd: Decimal(string: "1646366387780.3811246461127021")!,
                  rank: 1)
        ])
        
        #expect(response == expectedResponse)
        #expect(session.numberOfRetries == 3)
    }
    
    @Test("Error is thrown after maxAttempt is reached")
    func errorIsThrownAfterMaxAttemptIsReached() async throws {
        // Given
        let session = URLSessionStub()
        session.responseData = try TestResource.singleAssetResponse
        session.numberOfRetriesUntilSuccess = 4
        
        let networkController = NetworkController(urlSession: session)
        
        await #expect(throws: Error.self) {
            // When
            let response: AssetsResponse = try await networkController.fetchWithRetry(.getAssets(apiKey: ""), maxAttempts: 3)
        }
        
        // Then
        #expect(session.numberOfRetries == 3)
    }
}
