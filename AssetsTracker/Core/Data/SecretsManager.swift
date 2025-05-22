//
//  SecretsStore.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 23.05.25.
//

import Foundation
import SwiftUI

@Observable
final class SecretsManager {
        
    subscript (key: SecretKey) -> String? {
        get async {
            if let cachedValue = cache[key] {
                return cachedValue
            } else {
                let secret = await retrieve(secretFor: key)
                cache[key] = secret
                return secret
            }
        }
    }
    
    private let store: any SecretsStore<SecretKey, Data>
    private var cache: [SecretKey: String]
    
    init(store: any SecretsStore<SecretKey, Data> = KeychainStore(service: "com.alminhosic.AssetsTracker.ApiKeys"), cache: [SecretKey: String] = [:]) {
        self.store = store
        self.cache = cache
    }
    
    func save(secret: String?, for key: SecretKey) async throws {
        let data = secret?.data(using: .utf8)
        try await store.save(value: data, for: key)
        cache[key] = secret
    }
    
    private func retrieve(secretFor key: SecretKey) async -> String? {
        guard let data = await store.retrieve(key: key),
              let secret = String(data: data, encoding: .utf8) else {
            return nil
        }
        
        return secret
    }
}

#if DEBUG
extension SecretsManager {
    
    static func fixture(store: any SecretsStore<SecretKey, Data> = KeychainStore(service: "com.alminhosic.AssetsTracker.ApiKeys.debug"), cache: [SecretKey: String] = [:]) -> SecretsManager {
        return SecretsManager(store: store, cache: cache)
    }
}
#endif
