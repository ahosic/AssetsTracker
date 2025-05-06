//
//  AssetsResponse.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 05.04.25.
//

struct AssetsResponse: Equatable, Decodable {
    
    let data: [Asset]
}

#if DEBUG

extension AssetsResponse {
    
    static func fixture(data: [Asset] = [.fixture()]) -> Self {
        return AssetsResponse(data: data)
    }
}
#endif
