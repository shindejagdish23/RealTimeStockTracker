# Real-Time StockTracker 

A SwiftUI iOS app that tracks real-time price updates for 25 stock symbols using WebSocket.

---

## Features

- Live WebSocket connection via `wss://ws.postman-echo.com/raw`
- 25 stock symbols with random price simulation every 2 seconds
- Price change indicators (green/red) with 1s flash animation
- List sorted by price (highest first)
- Symbol detail screen with description and stats
- Deep link support: `stocks://symbol/{SYMBOL}`

---

## Architecture

**MVVM + Combine**

```
StockTracker/
App/
   └── RealTimeStockTrackerApp.swift       # App entry, injects EnvironmentObject
Models/
   └── StockSymbol.swift           # Immutable value type for stock data
Services/
   └── WebSocketService.swift      # URLSessionWebSocketTask + Combine
ViewModels/
   └── StockViewModel.swift        # Business logic, state management
Views/
   ├── FeedView.swift              # Main list + NavigationStack
   ├── StockRowView.swift          # Single row component
   └── SymbolDetailView.swift      # Detail screen
Helper/
    └── SymbolDescriptions.swift    # Static symbol descriptions
    └── DeepLinkHandler.swift    #Deeplink Navigation

```

---

## Deep Link

Add `stocks` as a URL scheme in your app's Info.plist, then:

```
stocks://symbol/AAPL
stocks://symbol/NVDA
```

---

## Requirements

- iOS 16+
- Xcode 14+
- Swift 5.7+
