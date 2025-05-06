//
//  Endpoint+CoinCap.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

import Foundation

extension Endpoint {
    
    private static let baseUrl = "rest.coincap.io"
    private static let apiKey = AssetsTrackerApp.environment.coinCapApiKey
    
    static func getAssets(apiKey: String = Self.apiKey) -> Endpoint {
        return Endpoint(host: baseUrl,
                        path: "/v3/assets",
                        queryItems: [URLQueryItem(name: "apiKey", value: apiKey)])
    }
    
    static func getRate(id: String, apiKey: String = Self.apiKey) -> Endpoint {
        return Endpoint(host: baseUrl,
                        path: "/v3/rates/\(id)",
                        queryItems: [URLQueryItem(name: "apiKey", value: apiKey)])
    }
}
