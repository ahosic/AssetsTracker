//
//  SingleRateResponse.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

struct SingleRateResponse: Equatable, Decodable {
    
    let data: Rate
}

#if DEBUG
extension SingleRateResponse {
    
    static func fixture(data: Rate = .fixture()) -> Self {
        return SingleRateResponse(data: data)
    }
}
#endif
