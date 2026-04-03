//
//  StockSymbol.swift
//  RealTimeStockTracker
//
//  Created by Jagdish Shinde on 06/03/26.
//

import Foundation
import SwiftUI

struct StockSymbol: Identifiable {
    let id: String
    let symbol: String
    var price: Double
    var previousPrice: Double
    var flashColor: Color?

    init(symbol: String, price: Double, previousPrice: Double) {
        self.id = symbol
        self.symbol = symbol
        self.price = price
        self.previousPrice = previousPrice
    }

    var priceChange: Double { price - previousPrice }
    var isUp: Bool { priceChange >= 0 }
    var changeIndicator: String { isUp ? "↑" : "↓" }
    var formattedPrice: String { String(format: "$%.2f", price) }
}
