//
//  Endpoint+CoinImage.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 08.04.25.
//

import Foundation

extension Endpoint {
    
    static func getCoinImage(assetId: String) -> Endpoint {
        return Endpoint(host: "raw.githubusercontent.com",
                        path: "/ErikThiart/cryptocurrency-icons/master/128/\(assetId).png")
    }
}
