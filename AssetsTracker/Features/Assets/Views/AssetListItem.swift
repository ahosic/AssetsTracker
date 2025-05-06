//
//  AssetListItem.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 07.04.25.
//

import SwiftUI

struct AssetListItem: View {
    
    let asset: Asset
    let price: Price

    var body: some View {
        HStack {
            CoinImage(assetId: asset.id)
                .frame(width: 32, height: 32)
            
            VStack(alignment: .leading) {
                Text(asset.name)
                    .font(.title3)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .padding(.bottom, 2)
                Text(asset.symbol)
                    .font(.caption)
            }
            .padding(.leading, 16)
            
            Spacer()
            
            VStack(alignment: .trailing) {
                PercentageChangeView(percentageValue: asset.changePercent24Hr)
                Text(price.formattedPrice)
                    .font(.caption)
            }
        }
    }
}



#Preview {
    AssetListItem(asset: .fixture(changePercent24Hr: 3.36),
                  price: Price(priceUsd: Decimal(string: "15687")!,
                               rate: .fixture()))
}


