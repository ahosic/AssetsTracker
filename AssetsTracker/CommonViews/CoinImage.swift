//
//  CoinImage.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 07.04.25.
//

import SwiftUI

struct CoinImage: View {
    
    let assetId: String
    
    var body: some View {
        AsyncImage(url: Endpoint.getCoinImage(assetId: assetId).url) { image in
            image
                .resizable()
                .aspectRatio(contentMode: .fit)
        } placeholder: {
            Color.gray
        }
    }
}
