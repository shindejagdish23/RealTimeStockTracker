//
//  FeedView.swift
//  RealTimeStockTracker
//
//  Created by Jagdish Shinde on 06/03/26.
//

import SwiftUI

struct FeedView: View {
    @EnvironmentObject var viewModel: StockViewModel
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            List(viewModel.stocks) { stock in
                NavigationLink(value: stock.symbol) {
                    StockRowView(stock: stock)
                }
                .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
            .navigationTitle("Stock Tracker")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    HStack(spacing: 6) {
                        Circle()
                            .fill(viewModel.connectionState == .connected ? Color.green : Color.red)
                            .frame(width: 10, height: 10)
                        Text(viewModel.connectionState == .connected ? "Connected" : "Disconnected")
                            .font(.caption.weight(.medium))
                            .foregroundColor(.secondary)
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { viewModel.toggleFeed() }) {
                        Text(viewModel.isRunning ? "Stop" : "Start")
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(viewModel.isRunning ? .red : .green)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(
                                Capsule()
                                    .stroke(viewModel.isRunning ? Color.red : Color.green, lineWidth: 1.5)
                            )
                    }
                }
            }
            .navigationDestination(for: String.self) { symbol in
                SymbolDetailView(symbol: symbol)
            }
        }
    }
}
