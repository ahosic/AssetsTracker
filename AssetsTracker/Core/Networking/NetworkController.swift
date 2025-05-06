//
//  NetworkController.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 05.04.25.
//

import Foundation

protocol NetworkControllerProtocol {
    /// Fetches data from an endpoint and retries the call if it fails.
    ///
    /// Note: Calls to the V2 API of Coincap.io are currently failing sometimes due to deprecation of the API. The V2 API is deprecated since March 31, 2025. However, retrying the call delivers the requested data. This retry logic is a simple workaround for this coding challenge if the V2 API is used.
    ///
    /// - Parameters:
    ///   - endpoint: the endpoint from which the data should be requested
    ///   - maxAttempts: max. number of times the network call should be retried until it fails. `maxAttempts` must be at least 1.
    /// - Returns: a decodable object
    func fetchWithRetry<T: Decodable>(_ endpoint: Endpoint, maxAttempts: Int) async throws -> T
}

final class NetworkController: NetworkControllerProtocol {
    
    private let urlSession: URLSessionProtocol
    
    init(urlSession: URLSessionProtocol = URLSession.shared) {
        self.urlSession = urlSession
    }
    
    func fetchWithRetry<T: Decodable>(_ endpoint: Endpoint, maxAttempts: Int = 3) async throws -> T {
        guard maxAttempts > 0 else {
            assertionFailure("maxAttempts must be 1 or more")
            throw AssetsError.invalidSetup
        }
        
        guard let url = endpoint.url else {
            assertionFailure("URL cannot be parsed! Host: \(endpoint.host) - Path: \(endpoint.path)")
            throw AssetsError.invalidUrl
        }
        
        var lastError: Error?
        for _ in 1...maxAttempts {
            do {
                return try await fetch(from: url)
            } catch {
                lastError = error
            }
        }
        
        throw lastError ?? AssetsError.networkRequestFailed
    }
    
    private func fetch<T: Decodable>(from url: URL) async throws -> T {
        let request = URLRequest(url: url)
        
        let (data, _) = try await urlSession.data(for: request)
        
        let response = try JSONDecoder().decode(T.self, from: data)
        return response
    }
}
