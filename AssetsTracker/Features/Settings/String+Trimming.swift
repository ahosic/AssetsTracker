//
//  String+Trimming.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 01.06.25.
//

import Foundation

extension String {
    
    func trimmedOrNil(by: CharacterSet) -> String? {
        let trimmedString = trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmedString.isEmpty ? nil : trimmedString
    }
}
