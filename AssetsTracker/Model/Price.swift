//
//  Price.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

import Foundation

struct Price {
    
    var formattedPrice: String {
        return numberFormatter.string(from: convertedPrice as NSDecimalNumber) ?? "USD \(priceUsd)"
    }
    
    var convertedPrice: Decimal {
        return priceUsd / (rate?.rateUsd ?? 1)
    }
    
    let priceUsd: Decimal
    let rate: Rate?
    
    private let numberFormatter: NumberFormatter
    
    init(priceUsd: Decimal, rate: Rate?) {
        self.priceUsd = priceUsd
        self.rate = rate
        
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .currency
        numberFormatter.currencyCode = rate?.symbol ?? "USD"
        self.numberFormatter = numberFormatter
    }
}

#if DEBUG
extension Price {
    
    static func fixture(priceUsd: Decimal = Decimal(string: "1568773.74239")!,
                        rate: Rate? = .fixture()) -> Self {
        return Price(priceUsd: priceUsd, rate: rate)
    }
}
#endif
