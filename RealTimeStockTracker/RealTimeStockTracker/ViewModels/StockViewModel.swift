//
//  StockViewModel.swift
//  RealTimeStockTracker
//
//  Created by Jagdish Shinde on 06/03/26.
//

import Foundation
import Combine
import SwiftUI

final class StockViewModel: ObservableObject {

    @Published var stocks: [StockSymbol] = []
    @Published var isRunning: Bool = false
    @Published var connectionState: WebSocketState = .disconnected

    private let webSocketService: WebSocketService
    private var cancellables = Set<AnyCancellable>()
    private var sendTimer: Timer?
    private var stockIndexBySymbol: [String: Int] = [:]

    private let symbols = [
        "AAPL", "GOOG", "TSLA", "AMZN", "MSFT",
        "NVDA", "META", "NFLX", "AMD",  "INTC",
        "ORCL", "CRM",  "ADBE", "PYPL", "UBER",
        "LYFT", "SPOT", "SNAP", "TWTR", "SQ",
        "SHOP", "ZOOM", "COIN", "RBLX", "PLTR"
    ]


    init(webSocketService: WebSocketService = WebSocketService()) {
        self.webSocketService = webSocketService
        setupInitialStocks()
        bindWebSocket()
    }

    // MARK: - Setup

    private func setupInitialStocks() {
        stocks = symbols.map {
            StockSymbol(symbol: $0, price: randomPrice(), previousPrice: randomPrice())
        }
        .sorted { $0.price > $1.price }

        rebuildStockIndex()
    }

    private func bindWebSocket() {
        // Observe connection state
        webSocketService.$connectionState
            .receive(on: DispatchQueue.main)
            .assign(to: &$connectionState)

        // Observe received updates
        webSocketService.$receivedUpdate
            .compactMap { $0 }
            .receive(on: DispatchQueue.main)
            .sink { [weak self] update in
                self?.applyUpdate(update)
            }
            .store(in: &cancellables)
    }

    // MARK: - Start / Stop

    func startFeed() {
        guard !isRunning else { return }
        isRunning = true
        webSocketService.connect()
        startSendingUpdates()
    }

    func stopFeed() {
        guard isRunning else { return }
        isRunning = false
        sendTimer?.invalidate()
        sendTimer = nil
        webSocketService.disconnect()
        for index in stocks.indices {
            stocks[index].flashColor = nil
        }
    }

    func toggleFeed() {
        isRunning ? stopFeed() : startFeed()
    }

    // MARK: - Sending

    private func startSendingUpdates() {
        sendTimer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            for stock in self.stocks {
                let newPrice = self.randomPrice(near: stock.price)
                self.webSocketService.send(symbol: stock.symbol, price: newPrice)
            }
        }
    }

    // MARK: - Apply Update

    private func applyUpdate(_ update: PriceUpdate) {
        guard let stockIndex = index(for: update.symbol) else { return }

        updatePrice(at: stockIndex, newPrice: update.price)
        highlightChange(at: stockIndex)
        sortStocksByPrice()
    }

    private func updatePrice(at index: Int, newPrice: Double) {
        stocks[index].previousPrice = stocks[index].price
        stocks[index].price = newPrice
    }

    private func highlightChange(at index: Int) {
        stocks[index].flashColor = stocks[index].isUp ? .green : .red
        clearHighlight(for: stocks[index].symbol)
    }

    private func clearHighlight(for symbol: String) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            guard let index = self.index(for: symbol) else { return }

            withAnimation(.easeOut(duration: 0.3)) {
                self.stocks[index].flashColor = nil
            }
        }
    }

    private func sortStocksByPrice() {
        stocks.sort { $0.price > $1.price }
        rebuildStockIndex()
    }

    private func rebuildStockIndex() {
        stockIndexBySymbol = Dictionary(
            uniqueKeysWithValues: stocks.enumerated().map { ($0.element.symbol, $0.offset) }
        )
    }

    private func index(for symbol: String) -> Int? {
        stockIndexBySymbol[symbol]
    }
    
    
    private func randomPrice() -> Double {
        Double.random(in: 50...1000)
    }

    private func randomPrice(near price: Double) -> Double {
        let change = Double.random(in: -15...15)
        return max(1.0, price + change)
    }

    func stock(for symbol: String) -> StockSymbol? {
        guard let index = index(for: symbol) else { return nil }
        return stocks[index]
    }
}
