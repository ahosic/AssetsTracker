//
//  AlertItem.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 07.04.25.
//

import Foundation
import SwiftUI

struct AlertItem: Identifiable {
    
    let id: UUID = UUID()
    
    let title: String
    let message: String
    let dismissButton: Alert.Button
}
