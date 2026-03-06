//
//  DeeplinkHandler.swift
//  RealTimeStockTracker
//
//  Created by Jagdish Shinde on 06/03/26.
//

import Foundation
import Combine

// MARK: - DeepLink

enum DeepLink: Equatable {
    case symbol(String)
    case unknown

    /// Parse a URL into a DeepLink
    /// Supported format: stocks://symbol/{SYMBOL}
    /// Example: stocks://symbol/AAPL
    static func resolve(from url: URL) -> DeepLink {
        guard
            url.scheme?.lowercased() == "stocks",
            url.host?.lowercased() == "symbol"
        else {
            return .unknown
        }

        // pathComponents returns ["/" , "AAPL"] so drop the leading slash
        let components = url.pathComponents.filter { $0 != "/" }
        guard let symbol = components.first, !symbol.isEmpty else {
            return .unknown
        }

        return .symbol(symbol.uppercased())
    }
}

// MARK: - DeepLinkHandler

final class DeepLinkHandler: ObservableObject {
    @Published var pendingDeepLink: DeepLink = .unknown

    func handle(url: URL) {
        let link = DeepLink.resolve(from: url)
        guard link != .unknown else { return }
        pendingDeepLink = link
    }

    func consume() {
        pendingDeepLink = .unknown
    }
}
