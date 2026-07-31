//
//  Payment.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct PaymentListResponse: Codable {
    let data: [Payment]
}

struct Payment: Codable, Identifiable {
    let id: Int
    let userId: Int
    let orderId: Int
    let amount: Double
    let method: String
    let status: String
    let transactionId: String
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case userId, orderId, amount, method, status, transactionId, createdAt
    }
}
