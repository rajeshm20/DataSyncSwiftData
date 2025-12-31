//
//  Item.swift
//  DataSyncSwiftData
//
//  Created by Rajesh Mani on 31/12/25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
