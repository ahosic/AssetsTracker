//
//  URLSessionStub.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

import Foundation

@testable import AssetsTracker

final class URLSessionStub: URLSessionProtocol {
    
    var responseData: Data?
    var response: URLResponse = HTTPURLResponse(
        url: URL(string: "https://example.com")!,
        statusCode: 200,
        httpVersion: nil,
        headerFields: nil
    )!
    
    var shouldThrowError = false
    var numberOfRetries = 0
    var numberOfRetriesUntilSuccess: Int = 0
    
    func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        numberOfRetries += 1
        
        return try await Task.detached {
            if self.numberOfRetries < self.numberOfRetriesUntilSuccess {
                throw StubError.intentionalFailure
            }
            
            if self.shouldThrowError {
                throw StubError.intentionalFailure
            }
            
            return (self.responseData ?? Data(), self.response)
        }.value
    }
}
