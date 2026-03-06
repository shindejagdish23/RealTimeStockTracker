//
//  SymbolDetailView.swift
//  RealTimeStockTracker
//
//  Created by Jagdish Shinde on 06/03/26.
//

import SwiftUI

struct SymbolDetailView: View {
    let symbol: String
    @EnvironmentObject var viewModel: StockViewModel

    var stock: StockSymbol? {
        viewModel.stock(for: symbol)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                // Price card
                VStack(alignment: .leading, spacing: 8) {
                    Text("Current Price")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    if let stock = stock {
                        HStack(alignment: .firstTextBaseline, spacing: 8) {
                            Text(stock.formattedPrice)
                                .font(.system(size: 42, weight: .bold, design: .monospaced))
                                .foregroundColor(.primary)

                            Text(stock.changeIndicator)
                                .font(.title)
                                .foregroundColor(stock.isUp ? .green : .red)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(stock.flashColor?.opacity(0.1) ?? Color(.secondarySystemBackground))
                                .animation(.easeOut(duration: 0.4), value: stock.flashColor)
                        )

                        HStack(spacing: 4) {
                            Image(systemName: stock.isUp ? "arrow.up.right" : "arrow.down.right")
                            Text(String(format: "%.2f", abs(stock.priceChange)))
                            Text("from last update")
                                .foregroundColor(.secondary)
                        }
                        .font(.subheadline.weight(.medium))
                        .foregroundColor(stock.isUp ? .green : .red)
                    }
                }

                Divider()

                // About
                VStack(alignment: .leading, spacing: 8) {
                    Text("About")
                        .font(.headline)
                    Text(SymbolDescriptions.description(for: symbol))
                        .font(.body)
                        .foregroundColor(.secondary)
                        .lineSpacing(4)
                }

                Divider()

                // Stats
                VStack(alignment: .leading, spacing: 12) {
                    Text("Stats")
                        .font(.headline)

                    if let stock = stock {
                        StatRow(label: "Symbol",         value: stock.symbol)
                        StatRow(label: "Last Price",     value: stock.formattedPrice)
                        StatRow(label: "Previous Price", value: String(format: "$%.2f", stock.previousPrice))
                        StatRow(label: "Change",         value: String(format: "%@%.2f", stock.isUp ? "+" : "-", abs(stock.priceChange)))
                    }
                }
            }
            .padding()
        }
        .navigationTitle(symbol)
        .navigationBarTitleDisplayMode(.large)
    }
}

// MARK: - StatRow
struct StatRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
        .font(.subheadline)
        .padding(.vertical, 4)
    }
}
