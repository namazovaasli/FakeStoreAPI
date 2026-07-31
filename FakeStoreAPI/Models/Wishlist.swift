//
//  Wishlist.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct WishlistListResponse: Codable {
    let data: [Wishlist]
}

struct Wishlist: Codable, Identifiable {
    let id: Int
    let userId: Int
    let productIds: [Int]
    let createdAt: String
    let updatedAt: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case userId, productIds, createdAt, updatedAt
    }
}
