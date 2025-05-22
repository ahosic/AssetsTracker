//
//  SecretsManagerTests.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 23.05.25.
//

import Foundation
import Testing

@testable import AssetsTracker

struct SecretsManagerTests {
    
    @Test("Secret is stored on save")
    func secretIsStoredOnSave() async throws {
        // Given
        let store = SecretsStoreStub()
        let manager = SecretsManager(store: store)
        let key = SecretKey.coinCapApiKey
        
        // When
        try await manager.save(secret: "test-api-key", for: key)
        
        // Then
        let storedData = try #require(await store.retrieve(key: key))
        #expect(String(data: storedData, encoding: .utf8) == "test-api-key")
    }
    
    @Test("Stored secret can be retrieved")
    func storedSecretCanBeRetrieved() async throws {
        // Given
        let key = SecretKey.coinCapApiKey
        let data = try #require("test-api-key".data(using: .utf8))
        
        let store = SecretsStoreStub(secrets: [key: data])
        let manager = SecretsManager(store: store)
        
        // When
        let retrievedData = try #require(await manager[key])
        
        // Then
        #expect(retrievedData == "test-api-key")
    }
    
    @Test("Secret is returned from cache once loaded")
    func secretIsReturnedFromCacheOnceLoaded() async throws {
        // Given
        let key = SecretKey.coinCapApiKey
        let data = try #require("test-api-key".data(using: .utf8))
        
        let store = SecretsStoreStub(secrets: [key: data])
        let manager = SecretsManager(store: store)
        
        // When
        _ = await manager[.coinCapApiKey]
        let apiKey = await manager[.coinCapApiKey]
        
        // Then
        #expect(await store.retrieveCallCount == 1)
        #expect(apiKey == "test-api-key")
    }
}


