//
//  NetworkControllerStub.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

import Foundation

@testable import AssetsTracker

final class NetworkControllerStub: NetworkControllerProtocol {
    
    var responseData: Decodable?
    var shouldThrowError: Bool = false
    
    private(set) var callCount: Int = 0
    
    init(responseData: Decodable? = nil) {
        self.responseData = responseData
    }
    
    func fetchWithRetry<T>(_ endpoint: AssetsTracker.Endpoint, maxAttempts: Int = 1) async throws -> T where T : Decodable {
        callCount += 1
        
        return try await Task.detached {
            if self.shouldThrowError {
                throw StubError.intentionalFailure
            }
            
            guard let data = self.responseData as? T else {
                throw StubError.invalidInputSetup
            }
            
            return data
        }.value
    }
}
