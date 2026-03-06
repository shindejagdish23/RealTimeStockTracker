//
//  StockSymbol.swift
//  RealTimeStockTracker
//
//  Created by Jagdish Shinde on 06/03/26.
//

import Foundation
import Combine
import SwiftUI

final class StockSymbol: ObservableObject, Identifiable {
    let id = UUID()
    let symbol: String
    @Published var price: Double
    @Published var previousPrice: Double
    @Published var flashColor: Color?

    init(symbol: String, price: Double, previousPrice: Double) {
        self.symbol = symbol
        self.price = price
        self.previousPrice = previousPrice
    }

    var priceChange: Double { price - previousPrice }
    var isUp: Bool { priceChange >= 0 }
    var changeIndicator: String { isUp ? "↑" : "↓" }
    var formattedPrice: String { String(format: "$%.2f", price) }
}
