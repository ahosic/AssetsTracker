//
//  Endpoint.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

import Foundation

struct Endpoint {
    
    let scheme: String
    let host: String
    let path: String
    let queryItems: [URLQueryItem]?
    
    var url: URL? {
        var urlComponents = URLComponents()
        urlComponents.scheme = "https"
        urlComponents.host = host
        urlComponents.path = path
        urlComponents.queryItems = queryItems
        return urlComponents.url
    }
    
    init(scheme: String = "https", host: String, path: String, queryItems: [URLQueryItem]? = nil) {
        self.scheme = scheme
        self.host = host
        self.path = path
        self.queryItems = queryItems
    }
}
