//
//  AssetsError.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 05.04.25.
//

enum AssetsError: Error {
    
    case decodingTypeMismatch
    case invalidUrl
    case networkRequestFailed
    case invalidSetup
    case secretEncodingFailed
    case secretNotAvailable
}
