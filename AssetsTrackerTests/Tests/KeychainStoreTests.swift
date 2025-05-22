//
//  KeychainStoreTests.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 24.05.25.
//

import Foundation
import Testing

@testable import AssetsTracker

final class KeychainStoreTests {
    
    private let baseServiceName = "com.alminhosic.AssetsTracker.KeychainStoreTests.ApiKeys"
            
    init() throws {
        try deleteKeychainItems()
    }
    
    deinit {
        try! deleteKeychainItems()
    }
    
    @Test("Saving a value is stored in keychain")
    func savingValueIsStoredInKeychain() async throws {
        // Given
        let store = makeKeychainStore()
        let apiKey = "test-api-key"
        let key = SecretKey.coinCapApiKey
        
        // When
        let value = try #require(apiKey.data(using: .utf8))
        try await store.save(value: value, for: key)
        
        // Then
        let retrievedValue = try #require(retrieveKeychainApiKey(key: key))
        #expect(retrievedValue == apiKey)
    }
    
    @Test("Update Keychain entry if entry exists already")
    func updateKeychainEntryIfEntryExistsAlready() async throws {
        // Given
        let store = makeKeychainStore()
        let apiKey1 = "test-api-key-1"
        let apiKey2 = "test-api-key-2"
        let key = SecretKey.coinCapApiKey
        
        // When
        let value1 = try #require(apiKey1.data(using: .utf8))
        try await store.save(value: value1, for: key)
        
        // Little delay – Otherwise Keychain access might be too fast in unit test so an immediate update after add fails with error errSecItemNotFound (OSStatus -25300)
        try await Task.sleep(for: .milliseconds(100))
        
        let value2 = try #require(apiKey2.data(using: .utf8))
        try await store.save(value: value2, for: key)
        
        // Then
        let retrievedValue = try #require(retrieveKeychainApiKey(key: key))
        #expect(retrievedValue == apiKey2)
    }
    
    @Test("Stored value is retrieved from Keychain")
    func storedValueIsRetrievedFromKeychain() async throws {
        // Given
        let store = makeKeychainStore()
        let apiKey = "test-api-key"
        let key = SecretKey.coinCapApiKey
        
        let value = try #require(apiKey.data(using: .utf8))
        try await store.save(value: value, for: key)
        
        // When
        let retrievedValue = try #require(await store.retrieve(key: key))
        
        // Then
        #expect(String(data: retrievedValue, encoding: .utf8) == apiKey)
    }
    
    @Test("Stored value is deleted when passed value is nil")
    func storedValueIsDeletedWhenPassedValueIsNil() async throws {
        // Given
        let store = makeKeychainStore()
        let apiKey = "test-api-key"
        let key = SecretKey.coinCapApiKey
        
        let value = try #require(apiKey.data(using: .utf8))
        try await store.save(value: value, for: key)
        
        _ = try #require(await store.retrieve(key: key))
        
        // When
        try await store.save(value: nil, for: key)
        
        // Then
        #expect(await store.retrieve(key: key) == nil)
    }
    
    private func makeKeychainStore(function: String = #function) -> KeychainStore {
        let service = "\(baseServiceName).\(function)"
        return KeychainStore(service: service)
    }
    
    private func deleteKeychainItems(secClasses: [CFString] = [kSecClassGenericPassword]) throws {
        try secClasses.forEach { secClass in
            let query: [CFString: Any] = [kSecClass: secClass]
            let status = SecItemDelete(query as CFDictionary)
            if status != errSecSuccess && status != errSecItemNotFound {
                throw KeychainError.unknownError(status)
            }
        }
    }
    
    private func retrieveKeychainApiKey(key: SecretKey, function: String = #function) -> String? {
        let service = "\(baseServiceName).\(function)"
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: service as CFString,
            kSecAttrAccount: key.rawValue as CFString,
            kSecReturnData: true,
            kSecMatchLimit: kSecMatchLimitOne
        ]
        
        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        
        guard status == errSecSuccess, let data = item as? Data else {
            return nil
        }
        
        return String(data: data, encoding: .utf8)
    }
}
