//
//  TestResource.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 05.04.25.
//

import Foundation

final class TestResource {
    
    static let bundle = Bundle(for: TestResource.self)
    
    static var singleAssetResponse: Data {
        get throws {
            let url = bundle.url(forResource: "singleAssetResponse", withExtension: "json")!
            return try Data(contentsOf: url)
        }
    }
    
    static var multipleAssetsResponse: Data {
        get throws {
            let url = bundle.url(forResource: "multipleAssetsResponse", withExtension: "json")!
            return try Data(contentsOf: url)
        }
    }
    
    private init() {
    }
}
