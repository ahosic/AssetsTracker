//
//  KeychainStore.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 24.05.25.
//

import Foundation
import Security

actor KeychainStore: SecretsStore {
    
    typealias Key = SecretKey
    typealias Value = Data
    
    private let service: String
    
    init(service: String) {
        self.service = service
    }
    
    func save(value: Value?, for key: Key) throws {
        guard let value else {
            try delete(key: key)
            return
        }
        
        if retrieve(key: key) == nil {
            try add(value: value, for: key)
        } else {
            try update(value: value, for: key)
        }
    }
    
    func retrieve(key: Key) -> Value? {
        var query = baseQuery(for: key)
        query[kSecMatchLimit as String] = kSecMatchLimitOne
        query[kSecReturnData as String] = true
        
        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        guard status == errSecSuccess else {
            return nil
        }
        
        return result as? Data
    }
    
    private func add(value: Value, for key: Key) throws {
        let baseQuery = baseQuery(for: key)
        var addQuery = baseQuery
        addQuery[kSecValueData as String] = value
        
        let status = SecItemAdd(addQuery as CFDictionary, nil)
        if status != errSecSuccess {
            throw KeychainError.savingFailed
        }
    }
    
    private func update(value: Value, for key: Key) throws {
        let baseQuery = baseQuery(for: key)
        
        let status = SecItemUpdate(baseQuery as CFDictionary, [kSecValueData as String: value] as CFDictionary)
        if status != errSecSuccess {
            print("Error code: \(status)")
            throw KeychainError.updateFailed
        }
    }
    
    private func delete(key: Key) throws {
        let query = baseQuery(for: key)
        let status = SecItemDelete(query as CFDictionary)
        if status != errSecSuccess && status != errSecItemNotFound {
            throw KeychainError.deleteFailed
        }
    }
    
    private func baseQuery(for key: Key) -> [String: Any] {
        return [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key.rawValue
        ]
    }
}
