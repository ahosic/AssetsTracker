//
//  AssetDetailsViewModel.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 05.04.25.
//

final class AssetDetailsViewModel {
    
    var name: String {
        return asset.name
    }
    
    var symbol: String {
        return asset.symbol
    }
    
    let marketCap: Price
    let price: Price
    
    private let asset: Asset
    private let rate: Rate?
    
    init(asset: Asset, rate: Rate?) {
        self.asset = asset
        self.rate = rate
        self.price = Price(priceUsd: asset.priceUsd, rate: rate)
        self.marketCap = Price(priceUsd: asset.marketCapUsd, rate: rate)
    }
}
