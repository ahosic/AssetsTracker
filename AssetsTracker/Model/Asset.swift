//
//  Asset.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 04.04.25.
//

import Foundation

struct Asset: Identifiable, Hashable, Decodable {
    
    let id: String
    
    let name: String
    let symbol: String
    
    let changePercent24Hr: Decimal
    let priceUsd: Decimal
    let marketCapUsd: Decimal
    
    let rank: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case symbol
        case changePercent24Hr
        case priceUsd
        case marketCapUsd
        case rank
    }
    
    init(id: String, name: String, symbol: String, changePercent24Hr: Decimal, priceUsd: Decimal, marketCapUsd: Decimal, rank: Int) {
        self.id = id
        self.name = name
        self.symbol = symbol
        self.changePercent24Hr = changePercent24Hr
        self.priceUsd = priceUsd
        self.marketCapUsd = marketCapUsd
        self.rank = rank
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.symbol = try container.decode(String.self, forKey: .symbol)
        
        let changePercent24HrString = try container.decode(String.self, forKey: .changePercent24Hr)
        
        guard let changePercentDecimal = Decimal(string: changePercent24HrString) else {
            throw AssetsError.decodingTypeMismatch
        }
        
        self.changePercent24Hr = changePercentDecimal
        
        let priceUsdString = try container.decode(String.self, forKey: .priceUsd)
        guard let priceUsdDecimal = Decimal(string: priceUsdString) else {
            throw AssetsError.decodingTypeMismatch
        }
        
        self.priceUsd = priceUsdDecimal
        
        let marketCapUsdString = try container.decode(String.self, forKey: .marketCapUsd)
        guard let marketCapUsdDecimal = Decimal(string: marketCapUsdString) else {
            throw AssetsError.decodingTypeMismatch
        }
        
        self.marketCapUsd = marketCapUsdDecimal
        
        let rankString = try container.decode(String.self, forKey: .rank)
        guard let rankInt = Int(rankString) else {
            throw AssetsError.decodingTypeMismatch
        }
        
        self.rank = rankInt
    }
}

#if DEBUG

extension Asset {
    
    static func fixture(id: String = "bitcoin",
                        name: String = "Bitcoin",
                        symbol: String = "BTC",
                        changePercent24Hr: Decimal = Decimal(string: "1.01")!,
                        priceUsd: Decimal = Decimal(string: "100.01")!,
                        marketCapUsd: Decimal = Decimal(string: "100000.01")!,
                        rank: Int = 1) -> Self {
        return Asset(id: id, name: name, symbol: symbol, changePercent24Hr: changePercent24Hr, priceUsd: priceUsd, marketCapUsd: marketCapUsd, rank: rank)
    }
}

#endif
