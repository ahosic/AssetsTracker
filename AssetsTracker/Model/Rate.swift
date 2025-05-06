//
//  Rate.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

import Foundation

struct Rate: Identifiable, Hashable, Decodable {
    
    let id: String
    let symbol: String
    let rateUsd: Decimal
    
    enum CodingKeys: String, CodingKey {
        case id
        case symbol
        case rateUsd
    }
    
    init(id: String, symbol: String, rateUsd: Decimal) {
        self.id = id
        self.symbol = symbol
        self.rateUsd = rateUsd
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        self.id = try container.decode(String.self, forKey: .id)
        self.symbol = try container.decode(String.self, forKey: .symbol)
        
        let rateUsdString = try container.decode(String.self, forKey: .rateUsd)
        guard let rateUsdDecimal = Decimal(string: rateUsdString) else {
            throw AssetsError.decodingTypeMismatch
        }
        
        self.rateUsd = rateUsdDecimal
    }
}

#if DEBUG
extension Rate {
    static func fixture(id: String = "euro",
                        symbol: String = "EUR",
                        rateUsd: Decimal = Decimal(string: "1.095")!) -> Self {
        return Rate(id: id, symbol: symbol, rateUsd: rateUsd)
    }
}
#endif
