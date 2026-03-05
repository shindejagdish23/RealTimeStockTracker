//
//  WebSocketService.swift
//  RealTimeStockTracker
//
//  Created by Jagdish Shinde on 05/03/26.
//

import Foundation
import Combine

enum WebSocketState {
    case connected
    case disconnected
}

struct PriceUpdate {
    let symbol: String
    let price: Double
}

final class WebSocketService: NSObject, ObservableObject {

    @Published var connectionState: WebSocketState = .disconnected
    @Published var receivedUpdate: PriceUpdate? = nil

    private var webSocketTask: URLSessionWebSocketTask?
    private var session: URLSession!
    private var cancellables = Set<AnyCancellable>()
    private var pingTimer: Timer?

    private let url = URL(string: "wss://ws.postman-echo.com/raw")!

    override init() {
        super.init()
        session = URLSession(configuration: .default, delegate: self, delegateQueue: OperationQueue())
    }

    func connect() {
        webSocketTask = session.webSocketTask(with: url)
        webSocketTask?.resume()
        receiveMessage()
        startPing()
    }

    func disconnect() {
        pingTimer?.invalidate()
        pingTimer = nil
        webSocketTask?.cancel(with: .normalClosure, reason: nil)
        webSocketTask = nil
        DispatchQueue.main.async {
            self.connectionState = .disconnected
        }
    }
    
    func send(symbol: String, price: Double) {
        guard connectionState == .connected else { return }
        let message = "\(symbol):\(String(format: "%.2f", price))"
        webSocketTask?.send(.string(message)) { error in
            if let error = error {
                print("WebSocket send error: \(error.localizedDescription)")
            }
        }
    }

    private func receiveMessage() {
        webSocketTask?.receive { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let message):
                switch message {
                case .string(let text):
                    self.parseMessage(text)
                default:
                    break
                }
                self.receiveMessage() // listen for next message
            case .failure(let error):
                print("WebSocket receive error: \(error.localizedDescription)")
                DispatchQueue.main.async {
                    self.connectionState = .disconnected
                }
            }
        }
    }

    private func parseMessage(_ text: String) {
        // Expected format: "AAPL:182.34"
        let parts = text.split(separator: ":")
        guard parts.count == 2,
              let price = Double(parts[1]) else { return }
        let symbol = String(parts[0])
        DispatchQueue.main.async {
            self.receivedUpdate = PriceUpdate(symbol: symbol, price: price)
        }
    }

    private func startPing() {
        pingTimer = Timer.scheduledTimer(withTimeInterval: 10, repeats: true) { [weak self] _ in
            self?.webSocketTask?.sendPing { error in
                if let error = error {
                    print("Ping error: \(error.localizedDescription)")
                }
            }
        }
    }
}

// MARK: - URLSessionWebSocketDelegate

extension WebSocketService: URLSessionWebSocketDelegate {
    func urlSession(_ session: URLSession,
                    webSocketTask: URLSessionWebSocketTask,
                    didOpenWithProtocol protocol: String?) {
        DispatchQueue.main.async {
            self.connectionState = .connected
        }
    }

    func urlSession(_ session: URLSession,
                    webSocketTask: URLSessionWebSocketTask,
                    didCloseWith closeCode: URLSessionWebSocketTask.CloseCode,
                    reason: Data?) {
        DispatchQueue.main.async {
            self.connectionState = .disconnected
        }
    }
}
