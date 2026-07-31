//
//  Review.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct ReviewListResponse: Codable {
    let data: [Review]
}

struct Review: Codable, Identifiable {
    let id: Int
    let userId: Int
    let productId: Int
    let rating: Int
    let comment: String
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case userId, productId, rating, comment, createdAt
    }
}
