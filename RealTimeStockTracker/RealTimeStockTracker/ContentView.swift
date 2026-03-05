//
//  ContentView.swift
//  RealTimeStockTracker
//
//  Created by Jagdish Shinde on 05/03/26.
//

import SwiftUI

import SwiftUI
import Combine

struct ContentView: View {

    private let service = WebSocketService()

    @State private var connectionState: WebSocketState = .disconnected
    @State private var receivedText: String = "No data received"

    private let symbols = ["AAPL", "GOOG", "MSFT", "TSLA"]

    var body: some View {

        VStack(spacing: 20) {

            Text("WebSocket Test")
                .font(.title)

            Text("Connection: \(connectionState == .connected ? "Connected" : "Disconnected")")
                .foregroundColor(connectionState == .connected ? .green : .red)

            Text(receivedText)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(8)

            HStack {
                Button("Connect") {
                    service.connect()
                }
                Button("Disconnect") {
                    service.disconnect()
                }
            }

            Button("Send Random Price") {

                let symbol = symbols.randomElement()!
                let price = Double.random(in: 100...300)

                service.send(symbol: symbol, price: price)
            }
        }
        .padding()
        .onReceive(service.$connectionState) { state in
            connectionState = state
        }
        .onReceive(service.$receivedUpdate) { update in
            guard let update = update else { return }
            receivedText = "\(update.symbol): \(update.price)"
        }
    }
}

#Preview {
    ContentView()
}
