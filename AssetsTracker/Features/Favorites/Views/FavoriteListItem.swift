//
//  FavoriteListItem.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 08.04.25.
//

import SwiftUI

struct FavoriteListItem: View {
    
    let asset: Asset
    let price: Price
    
    var body: some View {
        HStack(alignment: .center) {
            CoinImage(assetId: asset.id)
                .frame(width: 32, height: 32)
            
            VStack(alignment: .leading) {
                Text(asset.symbol)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 1)
                Text(asset.name)
                    .font(.title3)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .padding(.bottom, 2)
                
                Text(price.formattedPrice)
                    .font(.caption)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .padding(.horizontal, 16)
        }
    }
}

#Preview {
    FavoriteListItem(asset: .fixture(), price: .fixture())
}
