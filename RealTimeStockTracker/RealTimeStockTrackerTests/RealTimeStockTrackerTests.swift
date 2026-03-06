//
//  RealTimeStockTrackerTests.swift
//  RealTimeStockTrackerTests
//
//  Created by Jagdish Shinde on 05/03/26.
//


import XCTest
import Combine
@testable import RealTimeStockTracker
import SwiftUI

// MARK: - DeepLink Tests

final class DeepLinkTests: XCTestCase {

    func test_validSymbol() {
        let url = URL(string: "stocks://symbol/AAPL")!
        XCTAssertEqual(DeepLink.resolve(from: url), .symbol("AAPL"))
    }

    func test_symbolIsUppercased() {
        let url = URL(string: "stocks://symbol/nvda")!
        XCTAssertEqual(DeepLink.resolve(from: url), .symbol("NVDA"))
    }

    func test_wrongScheme() {
        let url = URL(string: "http://symbol/AAPL")!
        XCTAssertEqual(DeepLink.resolve(from: url), .unknown)
    }

    func test_wrongHost() {
        let url = URL(string: "stocks://detail/AAPL")!
        XCTAssertEqual(DeepLink.resolve(from: url), .unknown)
    }

    func test_missingSymbol() {
        let url = URL(string: "stocks://symbol/")!
        XCTAssertEqual(DeepLink.resolve(from: url), .unknown)
    }

    func test_multiplePathComponents_takesFirst() {
        let url = URL(string: "stocks://symbol/TSLA/extra")!
        XCTAssertEqual(DeepLink.resolve(from: url), .symbol("TSLA"))
    }
}

// MARK: - DeepLinkHandler Tests

final class DeepLinkHandlerTests: XCTestCase {

    var handler: DeepLinkHandler!

    override func setUp() {
        super.setUp()
        handler = DeepLinkHandler()
    }

    override func tearDown() {
        handler = nil
        super.tearDown()
    }

    func test_setsLink() {
        let url = URL(string: "stocks://symbol/GOOG")!
        handler.handle(url: url)
        XCTAssertEqual(handler.pendingDeepLink, .symbol("GOOG"))
    }

    func test_ignoresUnknownURL() {
        let url = URL(string: "https://example.com")!
        handler.handle(url: url)
        XCTAssertEqual(handler.pendingDeepLink, .unknown)
    }

    func test_consume_resetsToUnknown() {
        handler.handle(url: URL(string: "stocks://symbol/MSFT")!)
        handler.consume()
        XCTAssertEqual(handler.pendingDeepLink, .unknown)
    }
}

// MARK: - StockViewModel Tests

final class StockViewModelTests: XCTestCase {

    var viewModel: StockViewModel!

    override func setUp() {
        super.setUp()
        viewModel = StockViewModel()
    }

    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }

    func test_initialStocksCount() {
        XCTAssertEqual(viewModel.stocks.count, 25)
    }

    func test_stocksSortedByPriceDescending() {
        let prices = viewModel.stocks.map { $0.price }
        XCTAssertEqual(prices, prices.sorted(by: >))
    }

    func test_initialStateIsNotRunning() {
        XCTAssertFalse(viewModel.isRunning)
    }

    func test_initialConnectionIsDisconnected() {
        XCTAssertEqual(viewModel.connectionState, .disconnected)
    }

    func test_toggleFeed_startsWhenStopped() {
        viewModel.toggleFeed()
        XCTAssertTrue(viewModel.isRunning)
    }

    func test_toggleFeed_stopsWhenRunning() {
        viewModel.startFeed()
        viewModel.toggleFeed()
        XCTAssertFalse(viewModel.isRunning)
    }

    func test_stopFeed_clearsAllFlashColors() {
        for i in viewModel.stocks.indices {
            viewModel.stocks[i].flashColor = .green
        }
        viewModel.startFeed()
        viewModel.stopFeed()
        let hasAnyFlash = viewModel.stocks.contains { $0.flashColor != nil }
        XCTAssertFalse(hasAnyFlash)
    }

    func test_stockFor_returnsCorrectStock() {
        let stock = viewModel.stock(for: "AAPL")
        XCTAssertNotNil(stock)
        XCTAssertEqual(stock?.symbol, "AAPL")
    }

    func test_stockFor_returnsNilForUnknown() {
        XCTAssertNil(viewModel.stock(for: "UNKNOWN"))
    }
}

// MARK: - StockSymbol Tests

final class StockSymbolTests: XCTestCase {

    var stockUp: StockSymbol!
    var stockDown: StockSymbol!

    override func setUp() {
        super.setUp()
        stockUp   = StockSymbol(symbol: "AAPL", price: 200, previousPrice: 150)
        stockDown = StockSymbol(symbol: "AAPL", price: 100, previousPrice: 150)
    }

    override func tearDown() {
        stockUp   = nil
        stockDown = nil
        super.tearDown()
    }

    func test_isUp_whenPriceIncreased() {
        XCTAssertTrue(stockUp.isUp)
    }

    func test_isDown_whenPriceDecreased() {
        XCTAssertFalse(stockDown.isUp)
    }

    func test_priceChange_isCorrect() {
        XCTAssertEqual(stockUp.priceChange, 50)
    }

    func test_changeIndicator_up() {
        XCTAssertEqual(stockUp.changeIndicator, "↑")
    }

    func test_changeIndicator_down() {
        XCTAssertEqual(stockDown.changeIndicator, "↓")
    }
}

// MARK: - SymbolDescriptions Tests

final class SymbolDescriptionsTests: XCTestCase {

    func test_knownSymbol_returnsDescription() {
        let desc = SymbolDescriptions.description(for: "AAPL")
        XCTAssertFalse(desc.isEmpty)
        XCTAssertNotEqual(desc, "A publicly traded company listed on major stock exchanges.")
    }

    func test_unknownSymbol_returnsDefault() {
        let desc = SymbolDescriptions.description(for: "UNKNOWN")
        XCTAssertEqual(desc, "A publicly traded company listed on major stock exchanges.")
    }
}
