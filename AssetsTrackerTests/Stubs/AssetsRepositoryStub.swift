//
//  AssetsRepositoryStub.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

import Foundation

@testable import AssetsTracker

final class AssetsRepositoryStub: AssetsRepository {
    
    var assets: [Asset]
    var rate: Rate?
    var thrownError: Error?
    
    init(assets: [Asset] = [.fixture()], rate: Rate = .fixture()) {
        self.assets = assets
        self.rate = rate
    }
    
    func fetchAssets(forceRefresh: Bool = false) async throws -> [Asset] {
        return try await Task.detached {
            if let thrownError = self.thrownError {
                throw thrownError
            }
            return self.assets
        }.value
    }
    
    func fetchRate(id: CurrencyId, forceRefresh: Bool) async throws -> Rate? {
        return try await Task.detached {
            if let thrownError = self.thrownError {
                throw thrownError
            }
            
            return self.rate
        }.value
    }
}
