//
//  SettingsViewModelTests.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 23.05.25.
//

import Testing

@testable import AssetsTracker

struct SettingsViewModelTests {
    
    @Test("After initial retrieval and on input change hasPendingChanges is set to true")
    func onInputChangeHasPendingChangesIsSetToTrue() async {
        // Given
        let viewModel = makeViewModel()
        await viewModel.retrieveApiKey()
        
        // When
        viewModel.apiKey = "test"
        
        // Then
        #expect(viewModel.hasPendingChanges == true)
    }
    
    @Test("On saving hasPendingChanges is set to false")
    func onSavingHasPendingChangesIsSetToFalse() async {
        // Given
        let viewModel = makeViewModel()
        viewModel.apiKey = "test"
        
        // When
        await viewModel.savePendingChanges()
        
        // Then
        #expect(viewModel.hasPendingChanges == false)
    }
    
    @Test("HasPendingChanges is false if no changes are made")
    func hasPendingChangesIsFalseIfNoChangesAreMade() {
        // Given
        let viewModel = makeViewModel(apiKey: "test-key")
        
        // When
        viewModel.apiKey = "test-key"
        
        // Then
        #expect(viewModel.hasPendingChanges == false)
    }
    
    @Test("API Key is saved to secrets manager on save")
    func apiKeyIsSavedToSecretsManagerOnSave() async throws {
        // Given
        let secretsManager: SecretsManager = try makeSecretsManager()
        let viewModel = makeViewModel(secretsManager: secretsManager)
        
        // When
        viewModel.apiKey = "test-123-key"
        await viewModel.savePendingChanges()
        
        // Then
        #expect(await secretsManager[.coinCapApiKey] == "test-123-key")
    }
    
    @Test("API Key is loaded from Keychain on retrieveApiKey")
    func apiKeyIsLoadedFromKeychainOnRetrieveApiKey() async throws {
        // Given
        
        let secretsManager: SecretsManager = try makeSecretsManager(secrets: [.coinCapApiKey: "test-123-key"])
        let viewModel = makeViewModel(secretsManager: secretsManager)
        
        // When
        await viewModel.retrieveApiKey()
        
        // Then
        #expect(viewModel.apiKey == "test-123-key")
        #expect(viewModel.hasPendingChanges == false)
    }
    
    @Test("API Key is empty if not available in SecretsManager")
    func apiKeyIsEmptyIfNotAvailableInSecretsManager() async {
        // Given
        let viewModel = makeViewModel()
        
        // When
        await viewModel.retrieveApiKey()
        
        // Then
        #expect(viewModel.apiKey == "")
    }
    
    @Test("API Key is removed when nil is saved")
    func apiKeyIsRemovedWhenNilIsSaved() async throws {
        // Given
        let secretsManager: SecretsManager = try makeSecretsManager(secrets: [.coinCapApiKey: "test-key"])
        let viewModel = makeViewModel(secretsManager: secretsManager, apiKey: "")
        
        _ = try #require(await secretsManager[.coinCapApiKey])
        
        // When
        await viewModel.savePendingChanges()
        
        // Then
        #expect(await secretsManager[.coinCapApiKey] == nil)
    }
    
    @Test("Secret is trimmed for whitespaces and newlines")
    func secretIsTrimmedForWhitespaces() async throws {
        // Given
        let secretsManager: SecretsManager = try makeSecretsManager()
        let viewModel = makeViewModel(secretsManager: secretsManager)
        viewModel.apiKey = " test-api-key\n"
        
        // When
        await viewModel.savePendingChanges()
        
        // Then
        #expect(await secretsManager[.coinCapApiKey] == "test-api-key")
    }
    
    @Test("Error during saving sets alert item")
    func errorDuringSavingSetsAlertItem() async throws {
        // Given
        let store = SecretsStoreStub()
        await store.setError(KeychainError.savingFailed)
        
        let secretsManager: SecretsManager = .fixture(store: store)
        let viewModel = makeViewModel(secretsManager: secretsManager)
        
        // When
        await viewModel.savePendingChanges()
        
        // Then
        let refAlertItem = AlertItem.savingAPIKeyFailed
        #expect(viewModel.alertItem?.title == refAlertItem.title)
        #expect(viewModel.alertItem?.message == refAlertItem.message)
    }
        
    private func makeViewModel(secretsManager: SecretsManager = .fixture(store: SecretsStoreStub()),
                              apiKey: String = "") -> SettingsViewModel {
        return SettingsViewModel(secretsManager: secretsManager, apiKey: apiKey)
    }
    
    private func makeSecretsManager(secrets: [SecretKey: String] = [:]) throws -> SecretsManager {
        let secretsData = try secrets.mapValues { try #require($0.data(using: .utf8)) }
        return SecretsManager.fixture(store: SecretsStoreStub(secrets: secretsData))
    }
}
