//
//  StockRowView.swift
//  RealTimeStockTracker
//
//  Created by Jagdish Shinde on 06/03/26.
//

import SwiftUI

struct StockRowView: View {
    @ObservedObject var stock: StockSymbol
    var rank: Int = 0

    var body: some View {
        HStack(spacing: 12) {
            // Symbol badge
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.accentColor.opacity(0.15))
                    .frame(width: 52, height: 40)
                Text(stock.symbol)
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .foregroundColor(.accentColor)
            }

            Text(stock.symbol)
                .font(.system(.body, design: .default).weight(.semibold))
                .foregroundColor(.primary)

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text(stock.formattedPrice)
                    .font(.system(.body, design: .monospaced).weight(.bold))
                    .foregroundColor(.primary)

                HStack(spacing: 2) {
                    Text(stock.changeIndicator)
                    Text(String(format: "%.2f", abs(stock.priceChange)))
                        .font(.caption)
                }
                .font(.caption.weight(.medium))
                .foregroundColor(stock.isUp ? .green : .red)
            }
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 4)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(stock.flashColor?.opacity(0.12) ?? Color.clear)
                .animation(.easeOut(duration: 0.3), value: stock.flashColor)
        )
    }
}
