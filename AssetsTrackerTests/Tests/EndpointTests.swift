//
//  EndpointTests.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

import Testing

@testable import AssetsTracker

struct EndpointTests {
    
    @Test("Generic Endpoint URL construction")
    func genericEndpointURL() {
        // Given
        let endpoint = Endpoint(host: "example.com", path: "/my/path")
        
        // When
        let url = endpoint.url
        
        // Then
        #expect(url?.absoluteString == "https://example.com/my/path")
    }
    
    @Test("GET Assets Endpoint URL")
    func getAssetsEndpointURL() {
        // Given
        let endpoint = Endpoint.getAssets(apiKey: "abc123")
        
        // When
        let url = endpoint.url
        
        // Then
        #expect(url?.absoluteString == "https://rest.coincap.io/v3/assets?apiKey=abc123")
    }
    
    @Test("Get Rate Endpoint URL")
    func getRateEndpointURL() {
        // Given
        let endpoint = Endpoint.getRate(id: "euro", apiKey: "abc123")
        
        // When
        let url = endpoint.url
        
        // Then
        #expect(url?.absoluteString == "https://rest.coincap.io/v3/rates/euro?apiKey=abc123")
    }
    
    @Test("Get Coin Image Endpoint URL")
    func getCoinImageEndpointURL() {
        // Given
        let endpoint = Endpoint.getCoinImage(assetId: "bitcoin")
        
        // When
        let url = endpoint.url
        
        // Then
        #expect(url?.absoluteString == "https://raw.githubusercontent.com/ErikThiart/cryptocurrency-icons/master/128/bitcoin.png")
    }
}
