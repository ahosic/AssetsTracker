//
//  KeychainError.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 24.05.25.
//

import Foundation

enum KeychainError: Error {
    
    case savingFailed
    case updateFailed
    case deleteFailed
    case unknownError(OSStatus)
}
