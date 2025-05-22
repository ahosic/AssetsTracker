//
//  SettingsView.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 22.05.25.
//

import SwiftUI

struct SettingsView: View {
    
    enum Field {
        case apiKey
    }
    
    @State
    private var viewModel: SettingsViewModel
    
    @FocusState
    private var focusedField: Field?
    
    init(secretsManager: SecretsManager) {
        let settingsViewModel = SettingsViewModel(secretsManager: secretsManager)
        _viewModel = State(wrappedValue: settingsViewModel)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("API Key", text: $viewModel.apiKey)
                        .focused($focusedField, equals: .apiKey)
                        .onSubmit {
                            Task {
                                await savePendingChanges()
                            }
                        }
                    
                    Button("Save Changes") {
                        Task {
                            await savePendingChanges()
                        }
                    }
                    .disabled(!viewModel.hasPendingChanges)
                } header: {
                    Text("Server Settings")
                } footer: {
                    Text("This app uses the CoinCap API for providing real-time cryptocurrency prices. Please obtain your API key from the [CoinCap Dashboard](https://pro.coincap.io/dashboard).")
                }
            }
            .navigationTitle("Settings")
            .alert(item: $viewModel.alertItem) { item in
                Alert(title: Text(item.title), message: Text(item.message), dismissButton: item.dismissButton)
            }
            .task {
                await viewModel.retrieveApiKey()
            }
        }
    }
    
    private func savePendingChanges() async {
        focusedField = nil
        await viewModel.savePendingChanges()
    }
}

#Preview {
    SettingsView(secretsManager: .fixture(cache: [.coinCapApiKey: "test-123-key"]))
}
