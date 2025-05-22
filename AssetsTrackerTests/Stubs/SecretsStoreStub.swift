//
//  SecretsStoreStub.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 27.05.25.
//

import Foundation

@testable import AssetsTracker

actor SecretsStoreStub: SecretsStore {
    
    typealias Key = SecretKey
    typealias Value = Data
    
    var secrets: [Key: Value]
    
    var thrownError: Error?
    
    private(set) var retrieveCallCount: Int = 0
    
    init(secrets: [Key : Value] = [:]) {
        self.secrets = secrets
    }
    
    func save(value: Value?, for key: Key) throws {
        if let error = thrownError {
            throw error
        }
        
        secrets[key] = value
    }
    
    func retrieve(key: Key) -> Value? {
        retrieveCallCount += 1
        return secrets[key]
    }
    
    func setError(_ error: Error?) {
        thrownError = error
    }
}
