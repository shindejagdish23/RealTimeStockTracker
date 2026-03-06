//
//  RealTimeStockTrackerApp.swift
//  RealTimeStockTracker
//
//  Created by Jagdish Shinde on 05/03/26.
//

import SwiftUI

@main
struct RealTimeStockTrackerApp: App {
    @StateObject private var viewModel = StockViewModel()
    @StateObject private var deepLinkHandler = DeepLinkHandler()

    var body: some Scene {
        WindowGroup {
            FeedView()
                .environmentObject(viewModel)
                .environmentObject(deepLinkHandler)
                .onOpenURL { url in
                    deepLinkHandler.handle(url: url)
                }
        }
    }
}
