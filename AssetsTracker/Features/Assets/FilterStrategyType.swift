//
//  FilterStrategyType.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 05.04.25.
//

enum FilterStrategyType: String, CaseIterable, Identifiable {
    
    case topBest = "Top Best"
    case topWorst = "Top Worst"
    
    var id: String {
        return rawValue
    }
}
