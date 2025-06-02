//
//  SettingsViewModel.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 23.05.25.
//

import SwiftUI

@Observable
final class SettingsViewModel {
    
    var apiKey: String {
        didSet {
            guard apiKey != oldValue, isAlreadyLoadedFromSecrets else {
                return
            }
            
            hasPendingChanges = true
        }
    }
    
    var alertItem: AlertItem?
    
    private(set) var hasPendingChanges = false
    
    private var isAlreadyLoadedFromSecrets = false
    private let secretsManager: SecretsManager
    
    init(secretsManager: SecretsManager, apiKey: String = "") {
        self.apiKey = apiKey
        self.secretsManager = secretsManager
    }
    
    func savePendingChanges() async {
        do {
            let secret = apiKey.trimmedOrNil(by: .whitespacesAndNewlines)
            try await secretsManager.save(secret: secret, for: .coinCapApiKey)
            hasPendingChanges = false
        } catch {
            alertItem = .savingAPIKeyFailed
        }
    }
    
    func retrieveApiKey() async {
        defer {
            isAlreadyLoadedFromSecrets = true
        }
        
        guard let secret = await secretsManager[.coinCapApiKey] else {
            return
        }
        
        apiKey = secret
    }
}
