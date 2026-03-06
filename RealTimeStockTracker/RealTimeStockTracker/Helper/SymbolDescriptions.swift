//
//  SymbolDescriptions.swift
//  RealTimeStockTracker
//
//  Created by Jagdish Shinde on 06/03/26.
//

import Foundation

struct SymbolDescriptions {
    static let descriptions: [String: String] = [
        "AAPL": "Apple Inc. designs, manufactures, and markets smartphones, personal computers, tablets, wearables and accessories worldwide.",
        "GOOG": "Alphabet Inc. provides online advertising services, search engine technology, cloud computing, and AI through Google.",
        "TSLA": "Tesla, Inc. designs and manufactures electric vehicles, battery energy storage, solar panels and related products.",
        "AMZN": "Amazon.com Inc. is a global e-commerce and cloud computing company offering retail, AWS, and digital streaming services.",
        "MSFT": "Microsoft Corporation develops and supports software, services, devices, and solutions including Azure, Office, and Windows.",
        "NVDA": "NVIDIA Corporation designs GPUs for gaming, professional visualization, data centers, and AI computing.",
        "META": "Meta Platforms operates Facebook, Instagram, WhatsApp and is investing heavily in the metaverse and AR/VR.",
        "NFLX": "Netflix, Inc. is a subscription streaming service offering movies, TV series, documentaries and mobile games.",
        "AMD":  "Advanced Micro Devices designs and integrates CPUs, GPUs, and semi-custom chips for computing and gaming.",
        "INTC": "Intel Corporation designs, manufactures, and sells computer components and related products for data centers and PCs.",
        "ORCL": "Oracle Corporation offers database software, cloud solutions, enterprise software, and consulting services globally.",
        "CRM":  "Salesforce, Inc. provides customer relationship management (CRM) software and enterprise cloud computing solutions.",
        "ADBE": "Adobe Inc. offers digital media and marketing solutions including Photoshop, Acrobat, and Creative Cloud.",
        "PYPL": "PayPal Holdings enables digital and mobile payments on behalf of consumers and merchants worldwide.",
        "UBER": "Uber Technologies operates ride-hailing, food delivery, freight, and autonomous vehicle research platforms.",
        "LYFT": "Lyft, Inc. operates a peer-to-peer marketplace for on-demand ridesharing in the United States and Canada.",
        "SPOT": "Spotify Technology is the world's largest music streaming platform with podcasts and audiobook offerings.",
        "SNAP": "Snap Inc. operates Snapchat, a multimedia messaging app, and develops camera and AR technology.",
        "TWTR": "X Corp (formerly Twitter) is a social media platform for real-time public conversation and news sharing.",
        "SQ":   "Block, Inc. (formerly Square) provides financial and commerce tools for businesses and individuals.",
        "SHOP": "Shopify Inc. provides a cloud-based commerce platform for small and medium-sized businesses worldwide.",
        "ZOOM": "Zoom Video Communications provides video telephony and online chat services for remote collaboration.",
        "COIN": "Coinbase Global operates a cryptocurrency exchange platform for retail and institutional investors.",
        "RBLX": "Roblox Corporation operates an online entertainment platform for immersive 3D user-generated experiences.",
        "PLTR": "Palantir Technologies builds data integration and analytics platforms for government and commercial sectors."
    ]

    static func description(for symbol: String) -> String {
        descriptions[symbol] ?? "A publicly traded company listed on major stock exchanges."
    }
}
