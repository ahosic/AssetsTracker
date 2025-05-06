//
//  FilterStrategy.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 06.04.25.
//

struct FilterStrategyFactory {
    
    static func makeFilterStrategy(_ type: FilterStrategyType) -> FilterStrategy {
        switch type {
        case .topBest:
            return Top10BestStrategy()
        case .topWorst:
            return Top10WorstStrategy()
        }
    }
}

// MARK: - Strategy Protocol

protocol FilterStrategy {
    
    func filter(_ assets: [Asset]) -> [Asset]
}

// MARK: - Strategies

struct Top10BestStrategy: FilterStrategy {
    
    func filter(_ assets: [Asset]) -> [Asset] {
        let selection = assets.sorted { $0.rank < $1.rank }.prefix(10)
        return Array(selection)
    }
}

struct Top10WorstStrategy: FilterStrategy {
    
    func filter(_ assets: [Asset]) -> [Asset] {
        let selection = assets.sorted { $0.rank > $1.rank }.prefix(10)
        return Array(selection)
    }
}
