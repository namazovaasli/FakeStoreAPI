//
//  Order.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct OrderListResponse: Codable {
    let data: [Order]
}

struct Order: Codable, Identifiable {
    let id: Int
    let userId: Int
    let orderDate: String
    let status: String
    let totalAmount: Double
    let items: [OrderItem]

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case userId, orderDate, status, totalAmount, items
    }
}

struct OrderItem: Codable, Identifiable {
    var id: Int { productId }
    let productId: Int
    let name: String
    let quantity: Int
    let price: Double
}
